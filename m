From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] espanso: 2.1.8 -> 2.2-unstable-2024-05-14
Date: Tue, 14 May 2024 19:17:15 +0000
Message-ID: <311724.c2110976231@nixpkgs.nixlore.dev>
In-Reply-To: <311724@nixpkgs.nixlore.dev>
References: <311724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311724#issuecomment-2110976231
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would really love to get my Darwin changes integrated as well, outlined in https://github.com/NixOS/nixpkgs/pull/291484

I can make them as a separate PR.

Most importantly, I think this pre-release should contain https://github.com/espanso/espanso/commit/471c2841977aa650a08a786679adf2697706c69b which fixes a runtime crash-on-launch for aarch64-Darwin (I can confirm soon).
