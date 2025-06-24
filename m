From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] thunderbird-latest: 138.0.1 -> 139.0.2
Date: Tue, 24 Jun 2025 05:38:27 +0000
Message-ID: <418647.c2998887860@nixpkgs.nixlore.dev>
In-Reply-To: <418647@nixpkgs.nixlore.dev>
References: <418647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418647#issuecomment-2998887860
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the complication here is that 24.11 does not have the patches for clang (because noone's tried supporting darwin in 24.11 yet?), so the cherry-pick isn't perfectly clean, even though it was picked automatically.
