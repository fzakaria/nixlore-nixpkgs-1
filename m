From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffpb: init at 0.4.1
Date: Wed, 30 Oct 2024 16:37:40 +0000
Message-ID: <288955.rc1823006880@nixpkgs.nixlore.dev>
In-Reply-To: <288955.patch.93a5aeb5ade8@nixpkgs.nixlore.dev>
References: <288955@nixpkgs.nixlore.dev> <288955.patch.93a5aeb5ade8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288955#discussion_r1823006880
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffpb/package.nix b/pkgs/by-name/ff/ffpb/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  # tests require working internet connection
> +  doCheck = false;
> +
> +  meta = {
> +    description = "FFmpeg progress formatter to display a nice progress bar and an adaptative ETA timer";
> +    homepage = "https://github.com/althonos/ffpb";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ CaptainJawZ ];

```suggestion
    maintainers = with lib.maintainers; [ CaptainJawZ ];
    mainProgram = "ffpb";
```
