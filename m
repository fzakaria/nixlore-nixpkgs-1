From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2_proxy_nginx: allow placing the login page itself under a separate domain
Date: Sun, 25 Feb 2024 08:43:50 +0000
Message-ID: <273234.r1899630142@nixpkgs.nixlore.dev>
In-Reply-To: <273234@nixpkgs.nixlore.dev>
References: <273234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273234#pullrequestreview-1899630142
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! Please fix the eval error when not using the `oauth2_proxy.nginx` backend. I think it just needs a check for `cfg.virtualHosts != []`?
