From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-folder-size-exporter: init at 0.5.1
Date: Tue, 03 Sep 2024 17:34:06 +0000
Message-ID: <318540.rc1742434903@nixpkgs.nixlore.dev>
In-Reply-To: <318540.patch.86a1d10798cb@nixpkgs.nixlore.dev>
References: <318540@nixpkgs.nixlore.dev> <318540.patch.86a1d10798cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318540#discussion_r1742434903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-folder-size-exporter/package.nix b/pkgs/by-name/pr/prometheus-folder-size-exporter/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/MindFlavor/prometheus_folder_size_exporter";
> +    description = ''
> +      A Rust Prometheus exporter for folder size.
> +      This tool exports the folder size information (optionally including every subdir) in a format that Prometheus can understand.
> +    '';

```suggestion
    description = "Folder size exporter for Prometheus";
```
