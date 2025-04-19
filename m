From: "fiddlerwoaroof" <fiddlerwoaroof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: add fix-darwin-duplicate-lc-rpaths
Date: Sat, 19 Apr 2025 05:52:36 +0000
Message-ID: <398156.c2816556107@nixpkgs.nixlore.dev>
In-Reply-To: <398156@nixpkgs.nixlore.dev>
References: <398156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398156#issuecomment-2816556107
X-GitHub-Login: fiddlerwoaroof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gotten emacs to work using the contents of this repository: https://github.com/fiddlerwoaroof/emacs-nix-hack/tree/28936cbb87c87d6e6912c718cf4f4e581a6503d2/

Basically, you have to tell libgccjit where to find some libraries (that I think the changes in this patch removed) and then you have to process every `.eln` file to deduplicate rpaths.
