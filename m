From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-bin: Fix completion generation
Date: Sat, 03 Aug 2024 08:23:10 +0000
Message-ID: <331782.c2266636267@nixpkgs.nixlore.dev>
In-Reply-To: <331782@nixpkgs.nixlore.dev>
References: <331782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331782#issuecomment-2266636267
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YorikSar Thank you for catching that. I'll still have to reproduce this.
 
Is autopatchelf not run in the fixup phase as default? If so, then I'd move the install shell completion code to the postFixup phase. That seems cleaner to me because then we can profit from the default and don't have to manually patch.
