From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: emulatedPkgs
Date: Mon, 18 Mar 2024 21:58:43 +0000
Message-ID: <296787.c2005118615@nixpkgs.nixlore.dev>
In-Reply-To: <296787@nixpkgs.nixlore.dev>
References: <296787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296787#issuecomment-2005118615
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main difficulty aside from the implementation itself might be deciding what these derivations should do when the system doesn't support binfmt namespacing, since even within just the NixOS systems those with kernel >6.7 are still very much the minority.

This is a problem that will naturally solve itself in time. In the meantime, I think it's reasonable for these derivations to fail if the necessary kernel-features are not available.
