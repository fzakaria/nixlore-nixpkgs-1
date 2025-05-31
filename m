From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aider-chat-full: 0.83.2 -> 0.84.0
Date: Sat, 31 May 2025 19:07:14 +0000
Message-ID: <412546.c2925597147@nixpkgs.nixlore.dev>
In-Reply-To: <412546@nixpkgs.nixlore.dev>
References: <412546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412546#issuecomment-2925597147
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im merging this because if you close the other PRs ofborg will reopen new ones.
The simplest thing here is just using an mkif and having a conditional to put the update script if no variants have been enabled.
(Rather than trying to remove it conditionally)
