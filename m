From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.mkEUI64Suffix: init
Date: Tue, 09 Sep 2025 11:10:13 +0000
Message-ID: <416086.r3200595861@nixpkgs.nixlore.dev>
In-Reply-To: <416086@nixpkgs.nixlore.dev>
References: <416086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416086#pullrequestreview-3200595861
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work :+1: Does what it says, and adds value to lib.network

I found some slight adjustments:

- fix docstring typos, 
- tighten error message
- stricter delimiter handling would be nice
