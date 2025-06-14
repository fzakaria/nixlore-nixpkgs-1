From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-25.05] nodejs_24: 24.1.0 -> 24.2.0
Date: Sat, 14 Jun 2025 16:12:26 +0000
Message-ID: <416714.c2972852201@nixpkgs.nixlore.dev>
In-Reply-To: <416714@nixpkgs.nixlore.dev>
References: <416714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416714#issuecomment-2972852201
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg reports an error with `test-sqlite`, so it sounds like it tried to build without the SQLite fix. Is there any way to rebase so it picks it up?
