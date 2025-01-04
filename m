From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: firebase-tools
Date: Sat, 04 Jan 2025 00:26:51 +0000
Message-ID: <369813.c2569961320@nixpkgs.nixlore.dev>
In-Reply-To: <369813@nixpkgs.nixlore.dev>
References: <369813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369813#issuecomment-2569961320
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I filed the `nan` fix upstream, but since this build failure is blocking a number of us I chose to apply it as a local patch. Depending on how long the review takes I may pull the upstream patch instead.

@TomaSajt if I may ask for a favor, please ask your implementation questions here instead of in the PR. It reduces the risk the PR will be delayed.
