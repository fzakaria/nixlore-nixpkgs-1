From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-subtitle-lines: init at 0-unstable-2024-05-19
Date: Wed, 14 Aug 2024 19:35:01 +0000
Message-ID: <334694.rc1717459901@nixpkgs.nixlore.dev>
In-Reply-To: <334694.patch.ed15cbbff9b2@nixpkgs.nixlore.dev>
References: <334694@nixpkgs.nixlore.dev> <334694.patch.ed15cbbff9b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334694#discussion_r1717459901
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-subtitle-lines.nix b/pkgs/applications/video/mpv/scripts/mpv-subtitle-lines.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "mpv-subtitle-lines";
> +    rev = "f0a85c7ba3370b490c46a77dcb2e212c0b149a50";
> +    hash = "sha256-m9LHIz/hAOEq0DzHY3Jd1LM1cfxZng6Iaqrug1PfnAE=";
> +  };
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
Avoid `with lib;`
