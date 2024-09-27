From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/caddy: add options for ports and openFirewall
Date: Fri, 27 Sep 2024 06:41:48 +0000
Message-ID: <344586.c2378513882@nixpkgs.nixlore.dev>
In-Reply-To: <344586@nixpkgs.nixlore.dev>
References: <344586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344586#issuecomment-2378513882
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I changed the default value of the ports to null and conditionally open all ports on the firewall that are set to some value. What do you think?
