From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objection: init at 1.11.0-unstable-2024-09-13
Date: Tue, 26 Nov 2024 20:28:58 +0000
Message-ID: <347930.rc1859187532@nixpkgs.nixlore.dev>
In-Reply-To: <347930.patch.8f2eb9bab855@nixpkgs.nixlore.dev>
References: <347930@nixpkgs.nixlore.dev> <347930.patch.8f2eb9bab855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347930#discussion_r1859187532
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objection/package.nix b/pkgs/by-name/ob/objection/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  makeWrapperArgs = [
> +    "--prefix PATH : ${androidComposition.androidsdk}/libexec/android-sdk/build-tools/${buildToolsVersion}"
> +  ];
> +
> +  meta = {
> +    description = "Runtime mobile exploration toolkit, powered by Frida";
> +    homepage = "https://github.com/sensepost/objection";
> +    license = lib.licenses.gpl3;

No mentioning about "...any later version".

```suggestion
    license = lib.licenses.gpl3Only;
```
