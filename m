From: "adfaure" <adfaure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Tue, 22 Oct 2024 10:13:06 +0000
Message-ID: <323382.rc1810435505@nixpkgs.nixlore.dev>
In-Reply-To: <323382.rc1809334035@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev> <323382.rc1809334035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#discussion_r1810435505
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
> @@ -1,27 +1,41 @@
> [...]
> -    inherit version;
> -    pname = "KindleComicConverter";
> -    sha256 = "5dbee5dc5ee06a07316ae5ebaf21ffa1970094dbae5985ad735e2807ef112644";
> +  src = fetchFromGitHub {
> +    owner = "ciromattia";
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    hash = "sha256-CU068e7fLPn0hW+yfm1qRp8bX8/jvAYz2g715CIHa/Q=";

Thank you, I pushed the changes here 32ff09df7dc3e4c806476ccf0689db382f8fe6d9.

[edit]: Damn, wrong branch. BRB :sweat_smile:
