From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cynthion: build FPGA bitstreams
Date: Wed, 25 Jun 2025 20:44:29 +0000
Message-ID: <418303.rc2167599490@nixpkgs.nixlore.dev>
In-Reply-To: <418303.patch.a66b7e878002@nixpkgs.nixlore.dev>
References: <418303@nixpkgs.nixlore.dev> <418303.patch.a66b7e878002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418303#discussion_r2167599490
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cynthion/build-gateware.sh b/pkgs/development/python-modules/cynthion/build-gateware.sh
> @@ -0,0 +1,62 @@
> [...]
> +
> +    # run the builds in parallel
> +    local -a bitstreams pids
> +    bitstreams=(analyzer facedancer selftest)
> +    pids=()
> +
> +    local N i j k
> +    local platform bitstream platform_folder bitstream_out_path job_pid

`bitstream_out_path` seems to be unused
