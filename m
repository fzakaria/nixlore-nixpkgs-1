From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.15p4 -> 1.9.15p5
Date: Fri, 19 Jan 2024 12:05:42 +0000
Message-ID: <277844.c1900296728@nixpkgs.nixlore.dev>
In-Reply-To: <277844@nixpkgs.nixlore.dev>
References: <277844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277844#issuecomment-1900296728
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you set "sudo" as the mainProgram? This package provides multiple binaries, but I believe sudo can be considered the main one.

We probably should, though it has extremely limited value since there is no reason you'd ever want to run binaries from this derivation directly without going through the NixOS wrapper.

Definitely not going to do it in this PR though unless you can think of any reason to block a version bump on unrelated changes.
