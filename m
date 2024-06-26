From: "atemp" <atemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddnet 18.1 -> 18.2 (plus one patch to workaround a libcurl problem)
Date: Wed, 26 Jun 2024 08:28:28 +0000
Message-ID: <309360.c2191117949@nixpkgs.nixlore.dev>
In-Reply-To: <309360@nixpkgs.nixlore.dev>
References: <309360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309360#issuecomment-2191117949
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks, that helped

the libcurl PR seems to hit unstable now and now it works w/o the workaround, so i removed it

this PR is now really small as usual and works great for me
