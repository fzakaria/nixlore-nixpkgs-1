From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bk: init at 0.6.0
Date: Wed, 08 Nov 2023 20:11:12 +0000
Message-ID: <266324.rc1387149289@nixpkgs.nixlore.dev>
In-Reply-To: <266324.rc1387138789@nixpkgs.nixlore.dev>
References: <266324@nixpkgs.nixlore.dev> <266324.rc1387138789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266324#discussion_r1387149289
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bk/default.nix b/pkgs/applications/misc/bk/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles pkg-config ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/aeosynth/bk";
> +    description = "a terminal epud reader written in rust";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ VuiMuich ];
> +    platforms = lib.platforms.linux;

Out of curiosity, is this a recent requirement? In previous reviews of my PRs this was never requested so far.
