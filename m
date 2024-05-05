From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Sun, 05 May 2024 05:47:27 +0000
Message-ID: <262124.c2094642615@nixpkgs.nixlore.dev>
In-Reply-To: <262124@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#issuecomment-2094642615
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think it’s been enough time and upstream Node.js maintainers seem to be ignoring the PR, unfortunately. Let’s copy the patch for now so that sandboxed build on macOS is fixed for 24.05 release.
