From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sc-controller: 0.4.8.21 -> 0.5.0
Date: Thu, 27 Feb 2025 22:52:41 +0000
Message-ID: <385590.rc1974455363@nixpkgs.nixlore.dev>
In-Reply-To: <385590.patch.e35b8c0b4d0c@nixpkgs.nixlore.dev>
References: <385590@nixpkgs.nixlore.dev> <385590.patch.e35b8c0b4d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385590#discussion_r1974455363
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/sc-controller/scc_osd_keyboard.patch b/pkgs/misc/drivers/sc-controller/scc_osd_keyboard.patch
> @@ -0,0 +1,21 @@
> [...]
> +index 832d6e0..29e0cda 100755
> +--- a/scc/bin/scc_osd_keyboard.py
> ++++ b/scc/bin/scc_osd_keyboard.py
> +@@ -5,7 +5,7 @@ def sigint(*a):
> + 	print("\n*break*")
> + 	sys.exit(0)
> + 
> +-if __name__ == "__main__":

Why this patch?
