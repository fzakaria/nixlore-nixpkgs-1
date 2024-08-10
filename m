From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whatsie: init at 4.15.5
Date: Sat, 10 Aug 2024 18:00:30 +0000
Message-ID: <333700.rc1712682627@nixpkgs.nixlore.dev>
In-Reply-To: <333700.r2231486389@nixpkgs.nixlore.dev>
References: <333700@nixpkgs.nixlore.dev> <333700.r2231486389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333700#discussion_r1712682627
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/whatsie/default.nix b/pkgs/applications/networking/instant-messengers/whatsie/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "whatsie";
> +  version = "4.15.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "keshavbhatt";
> +    repo = "whatsie";
> +    rev = "refs/tags/v${finalAttrs.version}";

@Sigmanificient is this the recommended way of writing `rev`?
