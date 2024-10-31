From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: 2.1.1 -> 2.2.0
Date: Thu, 31 Oct 2024 05:34:59 +0000
Message-ID: <352156.c2449040884@nixpkgs.nixlore.dev>
In-Reply-To: <352156@nixpkgs.nixlore.dev>
References: <352156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352156#issuecomment-2449040884
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built `orca-slicer` and sliced some models, everything seems to work.

@jonboh for future reference, please do not create pull requests to git repositories from your master branch. Doing so makes simple commands like `git fetch upstream pull/352156/head:master` unavailable, since it wants to write into the `master` branch, which already exists.
