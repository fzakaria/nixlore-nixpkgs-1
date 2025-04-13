From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minver: bump to nix 2.18.0
Date: Sun, 13 Apr 2025 20:58:57 +0000
Message-ID: <398444.rc2041210477@nixpkgs.nixlore.dev>
In-Reply-To: <398444.patch.40cc908fabc2@nixpkgs.nixlore.dev>
References: <398444@nixpkgs.nixlore.dev> <398444.patch.40cc908fabc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398444#discussion_r2041210477
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/minver.nix b/lib/minver.nix
> @@ -1,2 +1,2 @@
>  # Expose the minimum required version for evaluating Nixpkgs
> -"2.3.17"

Why does this version actually needs to be packaged in Nix? We should be just able to use a different version of Nix for our tarball check, no?
