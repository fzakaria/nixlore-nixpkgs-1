From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Fri, 26 Apr 2024 11:48:50 +0000
Message-ID: <306767.rc1580914399@nixpkgs.nixlore.dev>
In-Reply-To: <306767.rc1580905890@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.rc1580905890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r1580914399
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pd/package.nix b/pkgs/by-name/pd/pd/package.nix
> @@ -0,0 +1,79 @@
> +{ rev ? "a0f8550034958d71cb998bfc1d029bb02ff83320"
> +, hash ? "sha256-0He3Ryqy4RxYuR2HbwGHJxegfOuKJ91B/JI+z2AK8wk="
> +
> +, lib
> +
> +, stdenv_32bit
> +, fetchFromGitHub
> +, fetchpatch

Also squash 7d818fea60246301f9e4870f847e24ca815fd380 with 60c9c632ded5b048c612c47c7bc753b754ccff4b to make commits like this:
```
maintainers: add PaulGrandperrin
pd: init at 0-unstable-2024-04-25
```
