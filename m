From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffpb: init at 0.4.1
Date: Tue, 29 Oct 2024 12:28:31 +0000
Message-ID: <288955.rc1820702692@nixpkgs.nixlore.dev>
In-Reply-To: <288955@nixpkgs.nixlore.dev>
References: <288955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288955#discussion_r1820702692
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffpb/default.nix b/pkgs/development/python-modules/ffpb/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  propagatedBuildInputs = [ tqdm ];
> +
> +  # tests require working internet connection
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description =
> +      "ffpb is an FFmpeg progress formatter. It will attempt to display a nice progress bar in the output, based on the raw ffmpeg output, as well as an adaptative ETA timer.";

```suggestion
    description = "FFmpeg progress formatter to display a nice progress bar and an adaptative ETA timer";
```
