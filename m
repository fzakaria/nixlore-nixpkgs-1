From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Sun, 17 Nov 2024 19:54:56 +0000
Message-ID: <351647.c2481502019@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2481502019
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird That did it thank you! I tried something along those lines and couldn't quite figure out the syntax 😅 Also, I had to add `config.allowUnfree = true; ` alongside the inherit for it to build correctly.
https://github.com/damiankorcz/nix-config/blob/main/common/software/xppen.nix

Now to hope this gets merged soon 🙏
