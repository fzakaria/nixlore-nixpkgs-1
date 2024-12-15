From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libuv: disable flaky darwin test and enable some tests on x64 darwin
Date: Sun, 15 Dec 2024 23:34:44 +0000
Message-ID: <364055.c2544185123@nixpkgs.nixlore.dev>
In-Reply-To: <364055@nixpkgs.nixlore.dev>
References: <364055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364055#issuecomment-2544185123
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would be better to backport the patch — it'll be noticed when updating, whereas a manually disabled test is unlikely to be.
