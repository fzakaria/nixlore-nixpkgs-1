From: "Herschenglime" <Herschenglime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcv-rack 2.6.0: Fails to launch with segfault
Date: Thu, 27 Mar 2025 21:34:34 +0000
Message-ID: <393113.c2759525114@nixpkgs.nixlore.dev>
In-Reply-To: <393113@nixpkgs.nixlore.dev>
References: <393113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393113#issuecomment-2759525114
X-GitHub-Login: Herschenglime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @afh, thanks for the quick response! I just got a chance to build and try it out, unfortunately it's the same error except now there's also no text in the dialog.

![Image](https://github.com/user-attachments/assets/bc478760-566e-466e-a88f-5efd93ef6de0)

I found https://www.reddit.com/r/vcvrack/comments/10jwjr9/222_on_linux_broken_after_update/ happening for someone else but way back for vcv 2.2.2.

I'd be willing to try deleting all my plugins, but I have no idea where they're stored on NixOS - I can't find the .Rack2 folder and it wasn't obvious to me that the plugins were installed in the nix store when I checked the path for Rack.

Thanks for your help!
