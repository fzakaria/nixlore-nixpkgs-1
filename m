From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josh: 23.12.04 -> 24.08.14
Date: Wed, 14 Aug 2024 10:14:46 +0000
Message-ID: <334583.rc1716669234@nixpkgs.nixlore.dev>
In-Reply-To: <334583.rc1716657185@nixpkgs.nixlore.dev>
References: <334583@nixpkgs.nixlore.dev> <334583.rc1716657185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334583#discussion_r1716669234
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/josh/default.nix b/pkgs/applications/version-management/josh/default.nix
> @@ -17,17 +17,18 @@ in
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "josh";
> -  version = "23.12.04";
> -  JOSH_VERSION = "r${version}";

Should be restored: https://github.com/josh-project/josh/blob/f0bc12c22cb4f51cefbdd9d4171c8de956bf1f69/josh-core/src/lib.rs#L91

I'll add a comment explaining this is actually used.
