From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wfview: init at latest
Date: Wed, 29 Nov 2023 23:31:23 +0000
Message-ID: <269686.rc1409988808@nixpkgs.nixlore.dev>
In-Reply-To: <269686.patch.4aa075d68c9a@nixpkgs.nixlore.dev>
References: <269686@nixpkgs.nixlore.dev> <269686.patch.4aa075d68c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269686#discussion_r1409988808
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qcustomplot/default.nix b/pkgs/applications/graphics/qcustomplot/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +      QCustomPlot is the solution for displaying of realtime data inside the
> +      application as well as producing high quality plots for other media.
> +    '';
> +
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ jake-arkinstall ];
> +  };
> +

```suggestion

  meta = {
    homepage = "https://qtcustomplot.com/";
    description = "A Qt C++ widget for plotting and data visualization";
    longDescription = ''
      QCustomPlot is a Qt C++ widget for plotting and data visualization.
      It has no further dependencies and is well documented. This plotting
      library focuses on making good looking, publication quality 2D plots,
      graphs and charts, as well as offering high performance for realtime
      visualization applications. QCustomPlot can export to various formats
      such as vectorized PDF files and rasterized images like PNG, JPG and BMP.
      QCustomPlot is the solution for displaying of realtime data inside the
      application as well as producing high quality plots for other media.
    '';
    license = lib.licenses.gpl3Plus;
    maintainers = with lib.maintainers; [ jake-arkinstall ];
    platforms = lib.platforms.linux;
  };

```
