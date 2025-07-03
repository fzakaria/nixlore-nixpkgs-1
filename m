From: "ananthb" <ananthb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tsnet-serve: init at 1.3.2
Date: Thu, 03 Jul 2025 07:30:32 +0000
Message-ID: <421056.c3031192781@nixpkgs.nixlore.dev>
In-Reply-To: <421056@nixpkgs.nixlore.dev>
References: <421056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421056#issuecomment-3031192781
X-GitHub-Login: ananthb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It worked because the original source was still present and recognized by hash. If you ran gc, you'd see that it had a hash mismatch

Gotcha. I tried it again after running `nix-collect-garbage` and it did what you said, thanks!
