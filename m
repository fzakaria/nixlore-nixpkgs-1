From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone-python: init at 0.1.12
Date: Wed, 19 Jun 2024 21:18:16 +0000
Message-ID: <288952.rc1646695035@nixpkgs.nixlore.dev>
In-Reply-To: <288952.patch.09fa1c430715@nixpkgs.nixlore.dev>
References: <288952@nixpkgs.nixlore.dev> <288952.patch.09fa1c430715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288952#discussion_r1646695035
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rclone-python/default.nix b/pkgs/development/python-modules/rclone-python/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    inherit pname version;
> +    sha256 = "kqHSHF4iVXTbQ4kIpCUi7/l+Rn8L/uvSAHyDcjqDSos=";
> +  };
> +
> +  propagatedBuildInputs = [ rclone rich ];
> +
> +  # tests require working internet connection
> +  doCheck = false;

I couldn't find any tests at all in the source repository.
