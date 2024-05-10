From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: Cross-compilation fix, various enhancements
Date: Fri, 10 May 2024 14:41:22 +0000
Message-ID: <310561.c2104732834@nixpkgs.nixlore.dev>
In-Reply-To: <310561@nixpkgs.nixlore.dev>
References: <310561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310561#issuecomment-2104732834
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this PR, could you split it up into two commits? One to move caddy and xcaddy into `by-name`, and another for the riscv64 fix (perhaps even have the commit be "disable manpage and shell completion on cross-compile", or something similarly descriptive)?
