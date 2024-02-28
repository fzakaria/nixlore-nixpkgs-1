From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thoughts on `isInOldestRelease`
Date: Wed, 28 Feb 2024 00:04:41 +0000
Message-ID: <291939.c1967940301@nixpkgs.nixlore.dev>
In-Reply-To: <291939@nixpkgs.nixlore.dev>
References: <291939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291939#issuecomment-1967940301
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or we could make a proper high-level interface: `mkDeprecationCycle { introducedIn = <upcoming release>; message = ...; }` which can return attributes like `warns` (bool), and `addMessage`, which can warn and/or throw.
