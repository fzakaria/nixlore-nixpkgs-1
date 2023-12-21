From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.converge`: Deprecate
Date: Thu, 21 Dec 2023 14:06:57 +0000
Message-ID: <275760.r1793028856@nixpkgs.nixlore.dev>
In-Reply-To: <275760@nixpkgs.nixlore.dev>
References: <275760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275760#pullrequestreview-1793028856
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The function is not obsolete - just bad.
It is not a burden to keep it around. By naming and keeping it, we can document its negative qualities, so that someone else doesn't fall into the trap of reimplementing it later.
