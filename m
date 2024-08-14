From: "geraldog" <geraldog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add aiosonic and onecache dependency
Date: Wed, 14 Aug 2024 01:21:20 +0000
Message-ID: <332808.c2287642465@nixpkgs.nixlore.dev>
In-Reply-To: <332808@nixpkgs.nixlore.dev>
References: <332808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332808#issuecomment-2287642465
X-GitHub-Login: geraldog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador That's some extensive work you've done. And no, I believe it would put unnecessary burden on maintenance to substitute localhost to 127.0.0.1 automatically, as in my opinion regex patterns tend to be prone to eventual breakage.

Therefore I would like to keep your contributions as-is and keep the tests disabled for Linux. It's a shame we don't get coverage on Linux just Darwin but in the end this has to be solved package-wide anyway.
