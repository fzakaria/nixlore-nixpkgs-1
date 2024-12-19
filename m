From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: postgis_sfcgal postgresql/postgis extension
Date: Thu, 19 Dec 2024 11:13:43 +0000
Message-ID: <366467.c2553447706@nixpkgs.nixlore.dev>
In-Reply-To: <366467@nixpkgs.nixlore.dev>
References: <366467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366467#issuecomment-2553447706
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually when I think about it, it's not really a package request, it's just an option for postgis.

Yes, it is just build configuration change.

I agree with adding `withSfcgal ? false` parameter.
