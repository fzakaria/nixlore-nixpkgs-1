From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] opencode: 0.0.52 -> 0.1.194
Date: Mon, 30 Jun 2025 20:42:55 +0000
Message-ID: <419604.c3020627226@nixpkgs.nixlore.dev>
In-Reply-To: <419604@nixpkgs.nixlore.dev>
References: <419604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419604#issuecomment-3020627226
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~@repparw could you try once more. I had `opencode-tui` commented out in commit [2d50aeb](https://github.com/NixOS/nixpkgs/pull/419604/commits/2d50aebee9d85a4d43a62259dcc42e6366ad65a3) to generate the node-module hashes faster, and forgot to uncomment it again. Maybe you used that commit. The latest push should fix that.~
