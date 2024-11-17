From: "damiankorcz" <damiankorcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xppen_{3,4}: init at {3.4.9-240607,4.0.7-250117}; nixos/xppen: init
Date: Sun, 17 Nov 2024 19:06:39 +0000
Message-ID: <351647.c2481433279@nixpkgs.nixlore.dev>
In-Reply-To: <351647@nixpkgs.nixlore.dev>
References: <351647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351647#issuecomment-2481433279
X-GitHub-Login: damiankorcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @gepbird,
I got my system to build correctly again with the latest unstable branch. The `apple-sdk` issue appears to be with the `syncplay` app so I removed it for now.

Now, I've tried what you suggested to get the XP Pen stuff working but now I'm getting `error: attribute 'currentSystem' missing` for the xppen.nix file. Any ideas?

Thanks for helping me with this again. Much appreciated!
