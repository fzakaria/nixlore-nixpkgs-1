From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] testers.runCommand: init
Date: Mon, 19 Aug 2024 18:23:09 +0000
Message-ID: <333236.rc1722185143@nixpkgs.nixlore.dev>
In-Reply-To: <333236.rc1716093271@nixpkgs.nixlore.dev>
References: <333236@nixpkgs.nixlore.dev> <333236.rc1716093271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333236#discussion_r1722185143
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/test/default.nix b/pkgs/build-support/testers/test/default.nix
> @@ -18,6 +18,29 @@ lib.recurseIntoAttrs {
> [...]
> +      script = ''
> +        mkdir $out
> +        touch $out/empty
> +        echo aaaaaaaaaaicjnrkeflncmrlk > $out/keymash
> +      '';
> +      hash = "sha256-eMy+6bkG+KS75u7Zt4PM3APhtdVd60NxmBRN5GKJrHs=";
> +    };
> +  };

`bork` and `dns-resolution` would, yes.
