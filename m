From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 15 Sep 2024 19:35:46 +0000
Message-ID: <308097.c2351763940@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2351763940
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was the commit that broke it: [force-pushed](https://github.com/NixOS/nixpkgs/compare/f980f41dec6830b8153bef3fe052faae6fe00892..d5c6dd163d933674a4e3871a89ddddb87036c751) the alvr-src branch from f980f41 to d5c6dd1

The f980f41 commit, which updated to 20.11,  works fine! 
Probably the changes on how RUSTFLAGS is dealt with on d5c6dd1 broke something
