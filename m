From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Fri, 18 Oct 2024 23:59:39 +0000
Message-ID: <348193.r2378971083@nixpkgs.nixlore.dev>
In-Reply-To: <348193@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#pullrequestreview-2378971083
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as stated previously, a lot of my initial concerns were somewhat paranoid and based on just being afraid that this will silently cause subtle differences that lead to difficult-to-diagnose issues, and now that i am aware of a wonderful mechanism named `disabledModules` (https://github.com/sodiboo/niri-flake/commit/48bf49eedd426f9bac96b2098f23d3c6227d08ca), i'm no longer afraid. that being said, i do still have some comments on a couple things about this PR more generally
