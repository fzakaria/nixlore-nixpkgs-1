From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pystac-client: init at 0.8.3
Date: Mon, 26 Aug 2024 14:04:46 +0000
Message-ID: <337434.rc1731301195@nixpkgs.nixlore.dev>
In-Reply-To: <337434.rc1731124114@nixpkgs.nixlore.dev>
References: <337434@nixpkgs.nixlore.dev> <337434.rc1731124114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337434#discussion_r1731301195
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystac-client/default.nix b/pkgs/development/python-modules/pystac-client/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    pytest-console-scripts
> +    pytest-mock
> +    pytest-recording
> +    requests-mock
> +  ];
> +
> +  disabledTests = [
> +    # tests are accessing network

Good idea. Done now.
