From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] replace `libtiff_4_5` with `libtiff_and_tools`, update `hylafaxplus`
Date: Sat, 06 Apr 2024 12:47:51 +0000
Message-ID: <298561.c2041073442@nixpkgs.nixlore.dev>
In-Reply-To: <298561@nixpkgs.nixlore.dev>
References: <298561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298561#issuecomment-2041073442
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Yarny0 (2024-03-24 09:00:54)
> Notifying `gscan2pdf` maintainer @pacien and
> contributor of the [`gscan2pdf` workaround pull
> request](https://github.com/NixOS/nixpkgs/pull/268836)
> @gador: I verified that `gscan2pdf` still builds with
> `libtiff_and_tools` 4.6.0t, but you might want to test the
> resulting package.  By the way: The `gscan2pdf` project seems
> to be already preparing for `libtiff` 4.6.0 compatibility:
> https://sourceforge.net/p/gscan2pdf/bugs/427/ .

I just tested saving and loading a TIFF file in gscan2pdf with this change;
All working fine.
