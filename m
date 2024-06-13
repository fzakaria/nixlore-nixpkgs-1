From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] autotools-language-server: init at 0.0.19
Date: Thu, 13 Jun 2024 06:50:58 +0000
Message-ID: <316901.rc1637647491@nixpkgs.nixlore.dev>
In-Reply-To: <316901.rc1637369384@nixpkgs.nixlore.dev>
References: <316901@nixpkgs.nixlore.dev> <316901.rc1637369384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316901#discussion_r1637647491
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autotools-language-server/package.nix b/pkgs/by-name/au/autotools-language-server/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "Freed-Wu";
> +    repo = "autotools-language-server";
> +    rev = version;
> +    hash = "sha256-V0EOV1ZmeC+4svc2fqV6AIiL37dkrxUJAnjywMZcENw=";
> +  };
> +  patches = [

> Each patch in nixpkgs applied to the upstream source should be documented, please explain the purpose of the patch.

Thanks, I forgot :). I commented on that commit in upstream's repo requesting the reason for that commit which I revert, and they replied a few days ago, but GitHub didn't notify me.. Now there is more info there, and I forced pushed a fix related to one of the dependencies related to the info there.
