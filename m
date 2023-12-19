From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enchant: 2.6.3 -> 2.6.5
Date: Tue, 19 Dec 2023 22:03:04 +0000
Message-ID: <275517.c1863534492@nixpkgs.nixlore.dev>
In-Reply-To: <275517@nixpkgs.nixlore.dev>
References: <275517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275517#issuecomment-1863534492
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is one caveat with the update: it needs a:
- [x] `unittest-cpp`: https://github.com/NixOS/nixpkgs/pull/275245

to go first. Thus marking this PR as a draft until the dependency lands.
