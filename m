From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libvlc (plugins.dat)
Date: Mon, 07 Apr 2025 15:18:46 +0000
Message-ID: <393651.c2783702717@nixpkgs.nixlore.dev>
In-Reply-To: <393651@nixpkgs.nixlore.dev>
References: <393651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393651#issuecomment-2783702717
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found my issue now, the segmentation fault was not due to the sorting but due to a typo. I will try pushing the patch upstream when my account has been approved.
