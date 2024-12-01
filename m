From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clang-tools: Improve wrapper script, add tests
Date: Sun, 01 Dec 2024 11:31:25 +0000
Message-ID: <354755.c2509724362@nixpkgs.nixlore.dev>
In-Reply-To: <354755@nixpkgs.nixlore.dev>
References: <354755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354755#issuecomment-2509724362
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think I've broken this in my hacked up version.

You're right, my patch breaks this (including other tools like `clang-move`) - I'm looking into it now.

As for the overall approach to the fix, I'm not 100% sold on it either - I just cobbled together something that works better than the current approach; I'm not sure why we need the `CPATH` and `CPLUS_INCLUDE_PATH` thingies 🤔
