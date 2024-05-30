From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdf: init at 0-unstable-2024-05-29
Date: Thu, 30 May 2024 21:29:07 +0000
Message-ID: <315575.rc1621447818@nixpkgs.nixlore.dev>
In-Reply-To: <315575.patch.e897944fded7@nixpkgs.nixlore.dev>
References: <315575@nixpkgs.nixlore.dev> <315575.patch.e897944fded7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315575#discussion_r1621447818
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  version = "0-unstable-2024-05-29";
> +
> +  src = fetchFromGitHub {
> +    owner = "itsjunetime";
> +    repo = "tdf";
> +    fetchSubmodules = true;
> +    rev = "51b49b01115d9e25c597c3c29768bf1069a6c6b2";
> +    hash = "sha256-CWnB1e/EWHqSqiOpK2SjlbAry5GHwPlZNP9RQkLA4zQ=";

```suggestion
    rev = "1e89a93879fbb7a5b78f43fbb61d0c99ce184e4f";
    hash = "sha256-Zl5XAaEGTPbOjlFltCQqhPyEExk7Xs+NY4uNtagCgCw=";
```
Update past the license being added then LGTM
