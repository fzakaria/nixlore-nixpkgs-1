From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: standardize JDKs on darwin
Date: Mon, 27 Jan 2025 05:06:52 +0000
Message-ID: <375212.c2614857900@nixpkgs.nixlore.dev>
In-Reply-To: <375212@nixpkgs.nixlore.dev>
References: <375212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375212#issuecomment-2614857900
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As best I can tell, all the packages broken on `aarch64-darwin` were already broken before this PR.

The `x86_64-darwin` build is running again (49 packages failed and it's been in the `checkPhase` for `heimdall` for over a day).
