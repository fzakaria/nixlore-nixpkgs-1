From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Brother mfcj880dw driver
Date: Thu, 29 Feb 2024 01:00:33 +0000
Message-ID: <279265.rc1506857233@nixpkgs.nixlore.dev>
In-Reply-To: <279265@nixpkgs.nixlore.dev>
References: <279265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279265#discussion_r1506857233
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfcj880dw-cupswrappe/package.nix b/pkgs/by-name/mf/mfcj880dw-cupswrappe/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +      --replace "\$ppd_file_name" "$TARGETFOLDER/brother_mfcj880dw_printer_en.ppd"
> +
> +    CPUSFILTERFOLDER=$out/lib/cups/filter
> +    mkdir -p $TARGETFOLDER $CPUSFILTERFOLDER
> +    ln -s ${mfcj880dwlpr}/lib/cups/filter/brother_lpdwrapper_mfcj880dw $out/lib/cups/filter/brother_lpdwrapper_mfcj880dw
> +    '';
> +
> +  cleanPhase = ''

There is no `cleanPhase`

Please apply the changes from https://github.com/NixOS/nixpkgs/pull/291609
