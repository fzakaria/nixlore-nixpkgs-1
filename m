From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] i3pystatus: unstable-2020-06-12 -> 3.35-unstable-2024-06-13, fix tests, move to by-name
Date: Tue, 16 Jul 2024 14:41:33 +0000
Message-ID: <327430.rc1679546037@nixpkgs.nixlore.dev>
In-Reply-To: <327430.rc1678205163@nixpkgs.nixlore.dev>
References: <327430@nixpkgs.nixlore.dev> <327430.rc1678205163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327430#discussion_r1679546037
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/i3/i3pystatus/package.nix b/pkgs/by-name/i3/i3pystatus/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    rev = "f3c539ad78ad1c54fc36e8439bf3905a784ccb34";
> +    sha256 = "3AGREY+elHQk8kaoFp8AHEzk2jNC/ICGYPh2hXo2G/w=";
> +  };
> +
> +  patches = [
> +    # absolutifies the path to the test data in buds test so it can be run from anywhere
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/enkore/i3pystatus/pull/869.patch";

Done
