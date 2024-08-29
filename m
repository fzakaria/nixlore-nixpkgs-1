From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Thu, 29 Aug 2024 10:45:03 +0000
Message-ID: <325630.rc1735980021@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1734345466@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1734345466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1735980021
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    muparserx
> +    opencv
> +    otb-itk
> +    otb-shark
> +    perl
> +    swig
> +    tinyxml
> +  ] ++ optionals enablePython [ python3 ] ++ optionals enablePython pythonInputs;

I have applied the changes!
