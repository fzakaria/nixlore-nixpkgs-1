From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-nvidia-gpu-exporter: initial version 1.2.1
Date: Fri, 01 Nov 2024 11:47:39 +0000
Message-ID: <308231.rc1825733147@nixpkgs.nixlore.dev>
In-Reply-To: <308231.patch.51e21c8bca77@nixpkgs.nixlore.dev>
References: <308231@nixpkgs.nixlore.dev> <308231.patch.51e21c8bca77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308231#discussion_r1825733147
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix b/pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "-X=github.com/prometheus/common/version.BuildDate=1970-01-01T00:00:00Z"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Nvidia GPU exporter for prometheus using nvidia-smi binary";
> +    homepage = "https://github.com/utkuozdemir/nvidia_gpu_exporter.git";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ck3d ];

```suggestion
  meta = {
    description = "Nvidia GPU exporter for prometheus using nvidia-smi binary";
    homepage = "https://github.com/utkuozdemir/nvidia_gpu_exporter";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ck3d ];
```
