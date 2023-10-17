From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: CA fixes
Date: Tue, 17 Oct 2023 08:32:24 +0000
Message-ID: <261571.r1681705405@nixpkgs.nixlore.dev>
In-Reply-To: <261571@nixpkgs.nixlore.dev>
References: <261571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261571#pullrequestreview-1681705405
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs tests. Could extend `lib/tests/misc.nix`. Maybe adapt `lib/tests/release.nix` to run with CA enabled so we can pass the real thing (especially when checking the string context).
