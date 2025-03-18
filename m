From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Zen Browser
Date: Tue, 18 Mar 2025 23:51:40 +0000
Message-ID: <327982.c2734972216@nixpkgs.nixlore.dev>
In-Reply-To: <327982@nixpkgs.nixlore.dev>
References: <327982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327982#issuecomment-2734972216
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Meanwhile to avoid the flatpak I have this flake that uses the binary release while a proper build works: https://github.com/MarceColl/zen-browser-flake
> 
> Why do you want to avoid the flatpak? I was thinking of installing it as a flatpak until it gets added to nixpkgs. Is there any reason I shouldn't, or something I should look out for if I do?

The Flatpak version isn't ideal for me, particularly because it has a bug.  I see a lot of issue reports where the menu font would be hard to see when you have dark mode turned on.  Not sure if they fixed it now.  Also, I frequently use the executable in the shell to open PDF files, I don't think that's easily doable with Flatpak.
