From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_juce:_7.0.11_=E2=86=92_8.0.4?=
Date: Sun, 15 Dec 2024 15:56:00 +0000
Message-ID: <356771.rc1885748245@nixpkgs.nixlore.dev>
In-Reply-To: <356771.rc1885677245@nixpkgs.nixlore.dev>
References: <356771@nixpkgs.nixlore.dev> <356771.rc1885677245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356771#discussion_r1885748245
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/juce/default.nix b/pkgs/development/misc/juce/default.nix
> @@ -43,28 +57,47 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  propagatedBuildInputs = [ fontconfig ];
>  
>    meta = with lib; {
>      description = "Cross-platform C++ application framework";
>      mainProgram = "juceaide";
> -    longDescription = "JUCE is an open-source cross-platform C++ application framework for desktop and mobile applications, including VST, VST3, AU, AUv3, RTAS and AAX audio plug-ins";
> +    longDescription = "Open-source cross-platform C++ application framework for creating desktop and mobile applications, including VST, VST3, AU, AUv3, AAX and LV2 audio plug-ins";
>      homepage = "https://github.com/juce-framework/JUCE";

Done
