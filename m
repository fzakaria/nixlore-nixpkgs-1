From: "X5tar" <X5tar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_micromamba_1.5.8_=E2=86=92_2.0.5?=
Date: Sun, 16 Feb 2025 14:38:15 +0000
Message-ID: <381974.c2661461097@nixpkgs.nixlore.dev>
In-Reply-To: <381974@nixpkgs.nixlore.dev>
References: <381974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381974#issuecomment-2661461097
X-GitHub-Login: X5tar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the insights! I just switched to NixOS and was looking to replicate my old workflow. You're right—`micromamba` is essentially a static build of `mamba`, and I ran into issues while trying to statically compile it on NixOS as well. It does seem like building mamba directly is the better approach.

I'll be using other tools to get my work done in the meantime, but I also want to take this opportunity to learn more about the nixpkgs packaging process and see if I can contribute a proper `mamba` package.

Feel free to close this issue if it's not needed, or leave it open in case someone else (or possibly me, if time allows) wants to work on it.
