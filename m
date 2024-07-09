From: "21CSM" <21CSM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onionshare
Date: Tue, 09 Jul 2024 04:19:32 +0000
Message-ID: <325498.c2216475688@nixpkgs.nixlore.dev>
In-Reply-To: <325498@nixpkgs.nixlore.dev>
References: <325498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325498#issuecomment-2216475688
X-GitHub-Login: 21CSM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package distutils was remove in Python 3.12.
Depends on upsteam.
I raised a PR for the fix: https://github.com/onionshare/onionshare/pull/1907
