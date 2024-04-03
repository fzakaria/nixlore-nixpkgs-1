From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Wed, 03 Apr 2024 06:08:33 +0000
Message-ID: <300402.c2033633940@nixpkgs.nixlore.dev>
In-Reply-To: <300402@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#issuecomment-2033633940
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've marked this as ready for review. It adds new functionality and could be used as a base to clean up this package a bit. The three-wrapper-deep style of this set of packages was originally very complex (but also exists for a reason, since we need to monkeypatch the expected binary MD5s in Therapist and dfhack, as well as create a game runtime directory that is symlinked into the store with directories for user data). Suggestions and further work on improving the style are welcome.
