From: "tstack" <tstack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnav: 0.11.2 -> 0.12.1
Date: Sat, 20 Apr 2024 14:38:10 +0000
Message-ID: <304752.c2067693911@nixpkgs.nixlore.dev>
In-Reply-To: <304752@nixpkgs.nixlore.dev>
References: <304752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304752#issuecomment-2067693911
X-GitHub-Login: tstack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like a dependency on `libarchive` is also missing.  That allows lnav to open up archive files and read the files within.
