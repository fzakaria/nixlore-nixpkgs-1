From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: add rsync to wrapper
Date: Thu, 17 Apr 2025 07:46:44 +0000
Message-ID: <399084.rc2048426055@nixpkgs.nixlore.dev>
In-Reply-To: <399084.patch.9e0eea626cff@nixpkgs.nixlore.dev>
References: <399084@nixpkgs.nixlore.dev> <399084.patch.9e0eea626cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399084#discussion_r2048426055
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-ci-local/package.nix b/pkgs/by-name/gi/gitlab-ci-local/package.nix
> @@ -5,6 +5,9 @@
>    nix-update-script,
>    gitlab-ci-local,
>    testers,
> +  makeWrapper,

```suggestion
  makeBinaryWrapper,
```
