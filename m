From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fish
Date: Tue, 18 Mar 2025 11:46:55 +0000
Message-ID: <390901.c2732917255@nixpkgs.nixlore.dev>
In-Reply-To: <390901@nixpkgs.nixlore.dev>
References: <390901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390901#issuecomment-2732917255
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests that have been failing are only affecting aarch64, and appear to be flaky. x86 was only mentioned in the previous issue in reference to binfmt building.
