From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions-gui: init at 0.4.4
Date: Tue, 02 Apr 2024 12:33:07 +0000
Message-ID: <269518.c2031923357@nixpkgs.nixlore.dev>
In-Reply-To: <269518@nixpkgs.nixlore.dev>
References: <269518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269518#issuecomment-2031923357
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the detailed explanation!
> 
> I will follow what you suggested and see how far I can go. So far it seems I need to copy `nixos/modules/programs/mouse-actions.nix` file locally and enable/use that. I did not get the last few points about gui option and udev rules and I'm not sure how to transfer/use files in `pkgs/by-name/mo/mouse-actions-gui/*` locally. But I will re-read, explore, and try when I get home. Thank you @TomaSajt

I went ahead and did what I wrote down, here it is in my config: https://github.com/TomaSajt/nixfiles/commit/d4e35046cd0b568b15fca0a141d3693a29cbc3c2
