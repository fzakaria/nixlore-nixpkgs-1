From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pulsemeeter: init at 1.2.14
Date: Thu, 13 Mar 2025 05:05:23 +0000
Message-ID: <389421.rc1992795906@nixpkgs.nixlore.dev>
In-Reply-To: <389421.r2680568690@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev> <389421.r2680568690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421#discussion_r1992795906
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -46,7 +46,7 @@ python3.pkgs.buildPythonApplication rec {
>    meta = {
>      description = "Replicating voicemeeter routing functionalities in linux with pulseaudio";
>      homepage = "https://github.com/theRealCarneiro/pulsemeeter";
> -    changelog = "https://github.com/theRealCarneiro/pulsemeeter/releases/tag/${version}";
> +    changelog = "https://github.com/theRealCarneiro/pulsemeeter/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/theRealCarneiro/pulsemeeter/releases/tag/${src.tag}";
```
is easiest
