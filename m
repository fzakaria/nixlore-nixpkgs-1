From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magnetophonDSP.VoiceOfFaust: 1.1.5 -> 1.1.7
Date: Thu, 15 May 2025 06:02:41 +0000
Message-ID: <407081.rc2090340602@nixpkgs.nixlore.dev>
In-Reply-To: <407081.patch.f0c0a87f8353@nixpkgs.nixlore.dev>
References: <407081@nixpkgs.nixlore.dev> <407081.patch.f0c0a87f8353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407081#discussion_r2090340602
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix b/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix
> @@ -11,13 +11,13 @@
> [...]
>    pname = "VoiceOfFaust";
> -  version = "1.1.5";
> +  version = "V1.1.7";
>  
>    src = fetchFromGitHub {
>      owner = "magnetophon";
>      repo = "VoiceOfFaust";
>      rev = version;

```suggestion
  version = "1.1.7";

  src = fetchFromGitHub {
    owner = "magnetophon";
    repo = "VoiceOfFaust";
    tag = "V${version}";
```
As far as I know the version must start with a digit
