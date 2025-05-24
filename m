From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llhttp: 9.2.1 -> 9.3.0
Date: Sat, 24 May 2025 18:25:50 +0000
Message-ID: <406115.c2906965434@nixpkgs.nixlore.dev>
In-Reply-To: <406115@nixpkgs.nixlore.dev>
References: <406115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406115#issuecomment-2906965434
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> opendht now tries to download llhttp at build time

That seems to have been fixed upstream, I've added the relevant commits as patches, and I've opened https://github.com/NixOS/nixpkgs/pull/410596 to properly update opendht.
