From: "kaleocheng" <kaleocheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Tue, 12 Nov 2024 14:47:12 +0000
Message-ID: <354969.rc1838234279@nixpkgs.nixlore.dev>
In-Reply-To: <354969.rc1836574635@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev> <354969.rc1836574635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#discussion_r1838234279
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/cuda-path.patch b/pkgs/by-name/ol/ollama/cuda-path.patch
> @@ -0,0 +1,26 @@
> +diff --git a/llama/Makefile b/llama/Makefile

indeed, we don't need the patch.  let me add a suffix with the major version
