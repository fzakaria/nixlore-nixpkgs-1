From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocq: init at 9.0+rc1
Date: Tue, 28 Jan 2025 10:21:12 +0000
Message-ID: <377439.c2618579719@nixpkgs.nixlore.dev>
In-Reply-To: <377439@nixpkgs.nixlore.dev>
References: <377439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377439#issuecomment-2618579719
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl CI green both here and on https://github.com/coq-community/coq-nix-toolbox/pull/318

There is definitely room for improvement (for instance by providing better support for writing the coq compatibility packages) but this is a first working version, enabling users to test that their rocq-only packages indeed compile without the coq compatibility shim.

Please take your time if you want to review this one a bit more carefully and ask any question, this is not urgently needed.
