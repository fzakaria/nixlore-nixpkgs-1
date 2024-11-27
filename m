From: "joealsubash" <joealsubash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Wed, 27 Nov 2024 15:31:29 +0000
Message-ID: <357608.rc1860872040@nixpkgs.nixlore.dev>
In-Reply-To: <357608@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#discussion_r1860872040
X-GitHub-Login: joealsubash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/fpga/ipbus-uhal/uhal.nix b/pkgs/development/embedded/fpga/ipbus-uhal/uhal.nix
> @@ -0,0 +1,85 @@
> [...]
> +      control link for particle-physics or other electronics,
> +      by implementing a simple A32/D32 control protocol
> +      for reading and modifying memory-mapped resources
> +      within FPGA-based hardware devices.
> +    '';
> +    platforms = platforms.linux;
> +    homepage = "https://ipbus.web.cern.ch/";
> +  };

Done now.
