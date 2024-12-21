From: "InSelfControll" <InSelfControll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.11 Plasma6 ISO is broken
Date: Sat, 21 Dec 2024 09:56:53 +0000
Message-ID: <363797.c2558069812@nixpkgs.nixlore.dev>
In-Reply-To: <363797@nixpkgs.nixlore.dev>
References: <363797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363797#issuecomment-2558069812
X-GitHub-Login: InSelfControll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those are likely separate issues. Does booting in nomodeset mode work? 

No, the Nvidia driver was also broken on 24.11 it couldn't detect the GPU correctly so always back to noveau.

I had to downgrade the OS to make it work, only after downgrading and disabling sddm my PC became more stable.
