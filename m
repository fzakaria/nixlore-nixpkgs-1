From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dia no longer supports creating and opening gzipped .dia files
Date: Mon, 24 Feb 2025 12:57:48 +0000
Message-ID: <373513.c2678344931@nixpkgs.nixlore.dev>
In-Reply-To: <373513@nixpkgs.nixlore.dev>
References: <373513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373513#issuecomment-2678344931
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably because zlib support of libxml2 is turned off by default in https://gitlab.gnome.org/GNOME/libxml2/-/commit/f7f14537727bf6845d0eea08cd1fdc30accc2a53 in fear of introducing unnecessary vulnerabilities.

@jtojnar what do you think of it? Do we enable it or just provide an option?
