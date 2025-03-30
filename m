From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Sun, 30 Mar 2025 15:25:26 +0000
Message-ID: <389363.c2764613274@nixpkgs.nixlore.dev>
In-Reply-To: <389363@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#issuecomment-2764613274
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First time trying out Logseq (from this PR), but when I start typing, after a bit I can't type anymore and the entire app freezes; I have to `kill -9` to actually kill it and there's nothing in the directory I pointed it to either.

I can't seem to run the old AppImage one because of electron being marked insecure (and no setting the env and --impure didn't work); so I'm not sure if this is related to this being packaged from source or not.
