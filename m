From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:53:21 +0000
Message-ID: <272380.rc1428618934@nixpkgs.nixlore.dev>
In-Reply-To: <272380.r1785073864@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.r1785073864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428618934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/openjfx/deps11.json b/pkgs/development/compilers/openjdk/openjfx/deps11.json
> @@ -0,0 +1,150 @@
> +{

We should keep the name of those deps.json or adjust the gitattributes file, so that github knows those are auto generated.
