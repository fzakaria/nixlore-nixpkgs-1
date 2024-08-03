From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pr: init at 0.0.2
Date: Sat, 03 Aug 2024 20:32:20 +0000
Message-ID: <330063.rc1702880854@nixpkgs.nixlore.dev>
In-Reply-To: <330063.rc1692511317@nixpkgs.nixlore.dev>
References: <330063@nixpkgs.nixlore.dev> <330063.rc1692511317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330063#discussion_r1702880854
X-GitHub-Login: JohnRTitor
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

I wonder why it provides the "ssh" binary at all.
