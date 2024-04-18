From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] snapcraft: init at 8.2.0
Date: Thu, 18 Apr 2024 14:51:20 +0000
Message-ID: <305035.rc1570918774@nixpkgs.nixlore.dev>
In-Reply-To: <305035.rc1570566362@nixpkgs.nixlore.dev>
References: <305035@nixpkgs.nixlore.dev> <305035.rc1570566362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305035#discussion_r1570918774
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snapcraft/package.nix b/pkgs/by-name/sn/snapcraft/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "canonical";
> +    repo = "snapcraft";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-ol1BiPjZJUXxHbUlL4nQwkjkH/mvPurnVDxY+kRhbRQ=";
> +  };
> +
> +  patches = [

I've added a description for each, but left them as files. Canonical has no aspiration to publish Snapcraft as anything other than a snap, and these patches are all to work around assumptions in the code that snapcraft is running in a snap. Hopefully that resolves this? :)
