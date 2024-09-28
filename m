From: "TheNightmanCodeth" <TheNightmanCodeth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_swift_5.8_=E2=86=92_6?=
Date: Sat, 28 Sep 2024 23:23:17 +0000
Message-ID: <343210.c2381021734@nixpkgs.nixlore.dev>
In-Reply-To: <343210@nixpkgs.nixlore.dev>
References: <343210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343210#issuecomment-2381021734
X-GitHub-Login: TheNightmanCodeth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been making some progress on this myself.

I've had varying degrees of success with a 3 stage bootstrap using swifts build scripts (not too dissimilar from [this approach](https://forums.swift.org/t/building-the-swift-project-on-linux-with-lld-instead-of-gold/73303/24)).

Worst of it is getting caught up at the llvm install phase in stage0, not sure how to move `clang-unwrapped` back to clang before it's installed. I can't find where the `cmake_install` script is generated, otherwise I could probably handle it in there. Once I can get past that I will have a working stage0.

I'm about to pause all that to try and get 6 building using the updated patches with the existing now-functional build script. 

If anyone else is working on this and would like to collab please reach out, I'm not sure where to look for any current work on this (if there is any). Otherwise I'll try and get my build logs human-readable and link them here.
