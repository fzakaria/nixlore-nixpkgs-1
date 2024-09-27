From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/caddy: add options for ports and openFirewall
Date: Fri, 27 Sep 2024 19:44:32 +0000
Message-ID: <344586.c2379944948@nixpkgs.nixlore.dev>
In-Reply-To: <344586@nixpkgs.nixlore.dev>
References: <344586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344586#issuecomment-2379944948
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just thought about the port options again and am not sure if `null` should be the default value. I had a look at some other NixOS modules that have a port option and the standard seems to be to use the real port number, so users could be confused by my solution.

Would it be better to have 80/443 as default with the option of setting the to null to remove them from the global config and the firewall? I personally think so, but as said earlier this could be a breaking change for some.

What do you think @drupol?
