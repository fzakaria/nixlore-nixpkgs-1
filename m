From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum-ltc: fix build
Date: Mon, 21 Apr 2025 14:29:43 +0000
Message-ID: <400016.rc2052473178@nixpkgs.nixlore.dev>
In-Reply-To: <400016.patch.449731d58e6a@nixpkgs.nixlore.dev>
References: <400016@nixpkgs.nixlore.dev> <400016.patch.449731d58e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400016#discussion_r2052473178
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/ltc-aiorpcX-version-bump.patch b/pkgs/applications/misc/electrum/ltc-aiorpcX-version-bump.patch
> @@ -23,22 +23,20 @@ index 04b0a77f3..2330ea921 100644
>   protobuf>=3.12
>   qdarkstyle>=2.7
>  -aiorpcx>=0.22.0,<0.23
> -+aiorpcx>=0.22.0,<0.24
> ++aiorpcx>=0.22.0

This is not functionally necessary as of now, but I altered it just in case
