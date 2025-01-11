From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.virtualenv -> time-machine-2.15 -> "Python 3.9 not supported"
Date: Sat, 11 Jan 2025 11:38:16 +0000
Message-ID: <372729.c2585212077@nixpkgs.nixlore.dev>
In-Reply-To: <372729@nixpkgs.nixlore.dev>
References: <372729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372729#issuecomment-2585212077
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled it for Python <= 3.10 to get rid of `backports-zoneinfo` which is required for Python 3.9 and older.
