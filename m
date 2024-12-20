From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-ctranslate2: 0.4.6 -> 0.5.1
Date: Fri, 20 Dec 2024 14:29:34 +0000
Message-ID: <366443.rc1894008797@nixpkgs.nixlore.dev>
In-Reply-To: <366443.patch.d31d1a9b315f@nixpkgs.nixlore.dev>
References: <366443@nixpkgs.nixlore.dev> <366443.patch.d31d1a9b315f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366443#discussion_r1894008797
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whisper-ctranslate2/package.nix b/pkgs/by-name/wh/whisper-ctranslate2/package.nix
> @@ -47,7 +47,7 @@ python3Packages.buildPythonApplication {
>    meta = {
>      description = "Whisper command line client compatible with original OpenAI client based on CTranslate2";
>      homepage = "https://github.com/Softcatala/whisper-ctranslate2";
> -    changelog = "https://github.com/Softcatala/whisper-ctranslate2/releases/tag/${version}";
> +    changelog = "https://github.com/Softcatala/whisper-ctranslate2/releases/tag/${src.tag}";

```suggestion
    changelog = "https://github.com/Softcatala/whisper-ctranslate2/releases/tag/${version}";
```

The attribute set is not recursive.
