From: "zzzsyyy" <zzzsyyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome/eog: add jxl support
Date: Fri, 19 Apr 2024 16:01:45 +0000
Message-ID: <269563.c2066867339@nixpkgs.nixlore.dev>
In-Reply-To: <269563@nixpkgs.nixlore.dev>
References: <269563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269563#issuecomment-2066867339
X-GitHub-Login: zzzsyyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to this [issue](https://github.com/libjxl/libjxl/issues/3144), some .jxl images are not are not thumbnailed correctly. upstream fixed this in https://github.com/libjxl/libjxl/pull/3218 and here the update pr https://github.com/NixOS/nixpkgs/pull/288419 (Idk why it hasn't been backported)

Other things seem to work fine
