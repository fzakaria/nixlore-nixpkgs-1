From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fiona: 1.9.5 -> 1.9.6
Date: Sat, 09 Mar 2024 05:46:37 +0000
Message-ID: <294306.c1986741090@nixpkgs.nixlore.dev>
In-Reply-To: <294306@nixpkgs.nixlore.dev>
References: <294306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294306#issuecomment-1986741090
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - Remove install requirement of setuptools, a regression introduced in 1.9.5.

~Please remove setuptools from nativeBuildInputs.~ Hm, it still fails without setuptools.
