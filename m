From: "meir" <meir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goread: init at 1.6.5
Date: Fri, 31 May 2024 06:49:45 +0000
Message-ID: <315903.rc1621827533@nixpkgs.nixlore.dev>
In-Reply-To: <315903.rc1621090599@nixpkgs.nixlore.dev>
References: <315903@nixpkgs.nixlore.dev> <315903.rc1621090599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315903#discussion_r1621827533
X-GitHub-Login: meir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goread/package.nix b/pkgs/by-name/go/goread/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-SRVXcdgtRpWqvO28CnUcx40nFJnG+Hd94Ezgaj5xK6A=";
> +  };
> +
> +  vendorHash = "sha256-/kxEnw8l9S7WNMcPh1x7xqiQ3L61DSn6DCIvJlyrip0=";
> +
> +  meta = with lib; {

is there a specific reason why you'd rather have it without this? 
looking through other packages and merge requests i don't see any specific standard for this used.
