From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spark: 3.5.0->3.5.1
Date: Tue, 19 Mar 2024 18:11:10 +0000
Message-ID: <297234.c2007834875@nixpkgs.nixlore.dev>
In-Reply-To: <297234@nixpkgs.nixlore.dev>
References: <297234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297234#issuecomment-2007834875
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/297234

4 packages failed to build:
python312Packages.dask-yarn python312Packages.dask-yarn.dist python312Packages.skein python312Packages.skein.dist

11 packages built:
hadoop hadoop2 hadoop_3_2 pig python311Packages.dask-yarn python311Packages.dask-yarn.dist python311Packages.skein python311Packages.skein.dist spark spark_3_3 spark_3_4
```

dask-yarn depends on skein. Skein is broken upstream.
