From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: 2.76 -> 2.77
Date: Thu, 24 Oct 2024 11:41:20 +0000
Message-ID: <346289.rc1814812923@nixpkgs.nixlore.dev>
In-Reply-To: <346289.patch.b5ef9e476298@nixpkgs.nixlore.dev>
References: <346289@nixpkgs.nixlore.dev> <346289.patch.b5ef9e476298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346289#discussion_r1814812923
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/libinput-gestures/default.nix b/pkgs/tools/inputmethods/libinput-gestures/default.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "2.77";
>  
>    src = fetchFromGitHub {
>      owner = "bulletmark";
>      repo = "libinput-gestures";
>      rev = version;
> -    sha256 = "sha256-Tb/gQ/2Ul4JzEiLEUPJBj9T6ZAqzMSPdgiofdnDj73Q=";
> +    sha256 = "sha256-eMXNlSgQSuN+/5SXJQjsylC1ygHS87sIEmnVGFk3pzA=";

```suggestion
    hash = "sha256-eMXNlSgQSuN+/5SXJQjsylC1ygHS87sIEmnVGFk3pzA=";
```
