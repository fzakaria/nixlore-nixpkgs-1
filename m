From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmolcas: fix pyparsing >= 3.11 compatibility
Date: Mon, 22 Jan 2024 13:46:59 +0000
Message-ID: <282890.rc1461885495@nixpkgs.nixlore.dev>
In-Reply-To: <282890.patch.9ad625fdfaa0@nixpkgs.nixlore.dev>
References: <282890@nixpkgs.nixlore.dev> <282890.patch.9ad625fdfaa0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282890#discussion_r1461885495
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/openmolcas/default.nix b/pkgs/applications/science/chemistry/openmolcas/default.nix
> @@ -2,6 +2,7 @@
>  , stdenv
>  , fetchFromGitLab
>  , fetchFromGitHub
> +, fetchpatch

```suggestion
```
Not used?
