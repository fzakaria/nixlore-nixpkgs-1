From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoPatchelfHook: fix --extra-args parsing
Date: Fri, 17 Nov 2023 12:55:48 +0000
Message-ID: <268034.rc1397259927@nixpkgs.nixlore.dev>
In-Reply-To: <268034.patch.b852b4fa5a0f@nixpkgs.nixlore.dev>
References: <268034@nixpkgs.nixlore.dev> <268034.patch.b852b4fa5a0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268034#discussion_r1397259927
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.py b/pkgs/build-support/setup-hooks/auto-patchelf.py
> @@ -336,7 +336,7 @@ def main() -> None:
>      )
>      parser.add_argument(
>          "--extra-args",
> -        nargs="*",
> +        nargs="...",

I could not find any documentation for "..." passed to nargs. What does it do ? How is it different from "*" ?
