From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cups vm tests: fix race condition, add more tests
Date: Tue, 29 Oct 2024 10:52:15 +0000
Message-ID: <338193.c2443881183@nixpkgs.nixlore.dev>
In-Reply-To: <338193@nixpkgs.nixlore.dev>
References: <338193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338193#issuecomment-2443881183
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests pass on x64 Linux, thanks! Might need to exclude them from Darwin, though, based on the build failure.
