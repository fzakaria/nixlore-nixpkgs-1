From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffpb: init at 0.4.1
Date: Wed, 30 Oct 2024 07:48:12 +0000
Message-ID: <288955.rc1822050185@nixpkgs.nixlore.dev>
In-Reply-To: <288955@nixpkgs.nixlore.dev>
References: <288955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288955#discussion_r1822050185
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffpb/default.nix b/pkgs/development/python-modules/ffpb/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "FFmpeg progress formatter to display a nice progress bar and an adaptative ETA timer";
> +    homepage = "https://github.com/althonos/ffpb";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ CaptainJawZ ];
> +  };

```suggestion
  meta = {
    description = "FFmpeg progress formatter to display a nice progress bar and an adaptative ETA timer";
    homepage = "https://github.com/althonos/ffpb";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ CaptainJawZ ];
  };
```
