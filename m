From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/peertube: crash on youtubeDL video import
Date: Tue, 10 Jun 2025 15:16:48 +0000
Message-ID: <397475.c2959664883@nixpkgs.nixlore.dev>
In-Reply-To: <397475@nixpkgs.nixlore.dev>
References: <397475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397475#issuecomment-2959664883
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is bad, it's trying to write to nix store even though the only place it should be writing is user home directory ($HOME).
> 
> If we can not patch it, [@liberodark](https://github.com/liberodark) could you open an issue upstream?

Hi,

Im go to look that thank for all tests.

Best Regards
