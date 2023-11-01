From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: 0.3.7 -> 1.1.0, add module & test
Date: Wed, 01 Nov 2023 00:44:06 +0000
Message-ID: <264593.rc1378286844@nixpkgs.nixlore.dev>
In-Reply-To: <264593.patch.9707745cf8af@nixpkgs.nixlore.dev>
References: <264593@nixpkgs.nixlore.dev> <264593.patch.9707745cf8af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264593#discussion_r1378286844
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ntpd-rs.nix b/nixos/tests/ntpd-rs.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = {
> +    maintainers = with lib.maintainers; [ fpletz ];
> +  };
> +
> +  nodes = {
> +    client = {
> +      services.ntpd-rs = {

Just a question, are these two independent and different configurations?
