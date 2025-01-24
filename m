From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zig: commonify & bootstrap
Date: Fri, 24 Jan 2025 23:19:10 +0000
Message-ID: <331011.c2613577818@nixpkgs.nixlore.dev>
In-Reply-To: <331011@nixpkgs.nixlore.dev>
References: <331011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331011#issuecomment-2613577818
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it hurt if this pr includes a patch for [std.system.darwin.getSdk](https://ziglang.org/documentation/master/std/#std.zig.system.darwin.getSdk) or does a seperate pr need to be made? As this is causing issues to package ghostty on darwin.

I have a fix for that in #376427, which I will rebase on top of this PR's changes tomorrow.
