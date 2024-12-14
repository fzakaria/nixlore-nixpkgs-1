From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffpb: init at 0.4.1
Date: Sat, 14 Dec 2024 10:11:15 +0000
Message-ID: <288955.rc1885011869@nixpkgs.nixlore.dev>
In-Reply-To: <288955.patch.93a5aeb5ade8@nixpkgs.nixlore.dev>
References: <288955@nixpkgs.nixlore.dev> <288955.patch.93a5aeb5ade8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288955#discussion_r1885011869
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ff/ffpb/package.nix b/pkgs/by-name/ff/ffpb/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  propagatedBuildInputs = [ python3Packages.tqdm ];
> +
> +  # tests require working internet connection
> +  doCheck = false;
> +
> +  meta = {
> +    description = "FFmpeg progress formatter to display a nice progress bar and an adaptative ETA timer";
> +    homepage = "https://github.com/althonos/ffpb";

```suggestion
    homepage = "https://github.com/althonos/ffpb";
    changelog = "https://github.com/althonos/ffpb/blob/master/CHANGELOG.md";
```
