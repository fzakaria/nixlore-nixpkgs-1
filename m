From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: handle $sourceRoot that starts with dash
Date: Sun, 09 Jun 2024 23:18:22 +0000
Message-ID: <317106.rc1632417799@nixpkgs.nixlore.dev>
In-Reply-To: <317106.patch.a3f1b476c711@nixpkgs.nixlore.dev>
References: <317106@nixpkgs.nixlore.dev> <317106.patch.a3f1b476c711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317106#discussion_r1632417799
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh b/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
> @@ -1,5 +1,9 @@
>  updateSourceDateEpoch() {
>      local path="$1"
> +    # Avoid passing option-looking directory to find. The example
> +    # is diffoscope-269:

Stupid line-wrapping suggestion:

```suggestion
    # Avoid passing option-looking directory to find. The example is diffoscope-269:
```
