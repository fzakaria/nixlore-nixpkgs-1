From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: cross compile
Date: Fri, 04 Apr 2025 13:29:56 +0000
Message-ID: <395996.c2778739850@nixpkgs.nixlore.dev>
In-Reply-To: <395996@nixpkgs.nixlore.dev>
References: <395996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395996#issuecomment-2778739850
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess we need to backport the fix for [jemalloc/jemalloc#2346](https://github.com/jemalloc/jemalloc/issues/2346).

nice find - perhaps let's just leave a note to do this when upgrading, though?
