From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf_data_converter: init at unstable-2024-03-12
Date: Sun, 17 Mar 2024 02:10:16 +0000
Message-ID: <296072.rc1527397376@nixpkgs.nixlore.dev>
In-Reply-To: <296072.rc1527241868@nixpkgs.nixlore.dev>
References: <296072@nixpkgs.nixlore.dev> <296072.rc1527241868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296072#discussion_r1527397376
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perf_data_converter/package.nix b/pkgs/by-name/pe/perf_data_converter/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +, jdk
> +, elfutils
> +, libcap
> +}:
> +
> +buildBazelPackage rec {
> +  pname = "perf_data_converter";
> +  version = "unstable-2024-03-12";

Done.
