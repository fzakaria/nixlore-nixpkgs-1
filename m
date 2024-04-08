From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sss_code: init at 0.2.0
Date: Mon, 08 Apr 2024 07:11:55 +0000
Message-ID: <302495.rc1555326988@nixpkgs.nixlore.dev>
In-Reply-To: <302495.r1985606150@nixpkgs.nixlore.dev>
References: <302495@nixpkgs.nixlore.dev> <302495.r1985606150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302495#discussion_r1555326988
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sss/default.nix b/pkgs/tools/misc/sss/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    outputHashes = {
> +      "mouse_position-0.1.3" = "sha256-N8/WCWQvD7K7hr8YVr2d+VYmMffmXKAO0S6KLmoHCSM=";
> +    };
> +  };
> +  nativeBuildInputs = [pkg-config];
> +  buildInputs = [fontconfig freetype libxcb];
> +  meta = with lib; {
> +    description = "SSS (Super ScreenShot) is a WIP: CLI/Lib to take amazing screenshot of code or screen ";

```suggestion
    description = "A CLI/Lib to take amazing screenshot of code or screen";
```
