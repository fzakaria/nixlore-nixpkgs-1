From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kmscon: prevents entering the desktop environment
Date: Mon, 03 Mar 2025 16:43:21 +0000
Message-ID: <385497.c2694974507@nixpkgs.nixlore.dev>
In-Reply-To: <385497@nixpkgs.nixlore.dev>
References: <385497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385497#issuecomment-2694974507
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested on rev 0196c0175e9191c474c26ab5548db27ef5d34b05

The problem is much more sinister. Looks like the GPU is completely unavailable. This means graphical sessions are unavailable (/dev/dri/cardX: device or resource is unavailable).


I have observed this being a reoccuring problem on kernel versions newer than 6.10, initially observed with unl0kr if it was running with a fbdev backend.

Could you try this on Linux 6.6 just to confirm it's not the same bullshit I've been incinerating my brain over?
