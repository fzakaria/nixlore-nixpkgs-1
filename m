From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvr-scan: init at 1.8.2
Date: Tue, 31 Mar 2026 17:02:43 +0000
Message-ID: <401564.rc3017164128@nixpkgs.nixlore.dev>
In-Reply-To: <401564.rc3012353968@nixpkgs.nixlore.dev>
References: <401564@nixpkgs.nixlore.dev> <401564.rc3012353968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401564#discussion_r3017164128
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dv/dvr-scan/package.nix b/pkgs/by-name/dv/dvr-scan/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    "opencv-contrib-python"
> +  ];
> +
> +  disabledTests = [
> +    # requires write permission in $HOME
> +    "test_cli"
> +    "test_scan_haze_maxarea"
> +    "test_scan_haze"

It appears to be a reasonable expectation. I'll try tonight. If so, I'll remove them from skipped tests. Thanks for the idea, I didn't know this hook existed
