From: "Fijxu" <Fijxu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crystal: add interpreter support
Date: Sun, 08 Feb 2026 23:39:55 +0000
Message-ID: <380842.c3868569095@nixpkgs.nixlore.dev>
In-Reply-To: <380842@nixpkgs.nixlore.dev>
References: <380842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380842#issuecomment-3868569095
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is MacOS with it's libffi building error the only thing that is holding this PR from being merged? Why not just exclude the interpreter from MacOS systems and merge this and wait for https://github.com/libffi/libffi/issues/571 to be solved? Because it doesn't look like it's going to be fixed any time soon (Last comment is from 2022) and this PR will go into a black hole while waiting.

I ask because I had to build crystal myself with a nixpkgs overlay so I could use the interpreter.
