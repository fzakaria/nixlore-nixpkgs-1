From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.py2bit: 0.3.0 -> 0.3.3
Date: Tue, 21 Jan 2025 15:45:43 +0000
Message-ID: <371196.rc1923963996@nixpkgs.nixlore.dev>
In-Reply-To: <371196.rc1903591808@nixpkgs.nixlore.dev>
References: <371196@nixpkgs.nixlore.dev> <371196.rc1903591808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371196#discussion_r1923963996
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py2bit/default.nix b/pkgs/development/python-modules/py2bit/default.nix
> @@ -1,29 +1,40 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [ "py2bitTest/test.py" ];
> +

Resolved, upstream fixed their release process :)
