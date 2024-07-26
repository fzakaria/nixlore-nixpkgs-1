From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pr: init at 0.0.2
Date: Fri, 26 Jul 2024 05:02:00 +0000
Message-ID: <330063.rc1692515142@nixpkgs.nixlore.dev>
In-Reply-To: <330063.rc1692511317@nixpkgs.nixlore.dev>
References: <330063@nixpkgs.nixlore.dev> <330063.rc1692511317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330063#discussion_r1692515142
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pr/package.nix b/pkgs/by-name/gi/git-pr/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +  vendorHash = "sha256-tu5C7hz6UTgn/jCCotXzZHlUmGVNERhA7Osxi31Domk=";
> +
> +  meta = {
> +    homepage = "https://pr.pico.sh";
> +    description = "Simple git collaboration tool";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ sigmanificient ];
> +    mainProgram = "ssh";

No i dont think so, mainProgram is use to designate of one the binaries provided by the derivation as the main one
