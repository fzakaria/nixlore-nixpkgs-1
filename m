From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/caddy: add options for ports and openFirewall
Date: Fri, 27 Sep 2024 06:25:25 +0000
Message-ID: <344586.c2378493353@nixpkgs.nixlore.dev>
In-Reply-To: <344586@nixpkgs.nixlore.dev>
References: <344586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344586#issuecomment-2378493353
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way of dealing with the breaking change could be to conditionally add the port settings only if they differ from the default (just like email is only added if specified by the user).
