From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang_27: init 27.0; erlang_27-rc3: remove
Date: Fri, 24 May 2024 14:23:04 +0000
Message-ID: <313173.c2129654539@nixpkgs.nixlore.dev>
In-Reply-To: <313173@nixpkgs.nixlore.dev>
References: <313173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313173#issuecomment-2129654539
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for the other comments, I am planning to put together a post on Erlang forums to gather some nix related feedback. But I think removing the Rx versions is less controversial than removing the `javac ` versions. Unsure though.

No version was removed. Using `_` for separating package name and version is standard in nixpkgs. The use of `R` was non-standard.

What needs to happen is to remove the `R` aliases.
