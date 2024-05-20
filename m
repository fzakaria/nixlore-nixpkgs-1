From: "clebs" <clebs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wideriver: init at 1.1.0
Date: Mon, 20 May 2024 21:01:51 +0000
Message-ID: <311935.rc1607284455@nixpkgs.nixlore.dev>
In-Reply-To: <311935.rc1607282202@nixpkgs.nixlore.dev>
References: <311935@nixpkgs.nixlore.dev> <311935.rc1607282202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311935#discussion_r1607284455
X-GitHub-Login: clebs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wideriver/package.nix b/pkgs/by-name/wi/wideriver/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "alex-courtis";
> +    repo = "wideriver";
> +    rev = version;
> +    sha256 = "sha256-Jn3DfflDlMSZMlSRBfzQeEUKgYLctd/PiQRWH8uwtlU=";
> +  };
> +
> +  nativeBuildInputs = [

Reverted the change!
Will leave resolution open this time 😅
