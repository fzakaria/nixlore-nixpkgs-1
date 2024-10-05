From: "CyberDruga" <CyberDruga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chatterino2: no window decoration in Gnome on non NixOS
Date: Sat, 05 Oct 2024 23:10:52 +0000
Message-ID: <345644.c2395222034@nixpkgs.nixlore.dev>
In-Reply-To: <345644@nixpkgs.nixlore.dev>
References: <345644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345644#issuecomment-2395222034
X-GitHub-Login: CyberDruga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, so for my last test I booted a NixOS image and ran Chatterino inside it and it works there just fine. Another thing 

So I guess NixOS has some fix for gnome or something that I'm not aware of which is not present when you install it through nix in other linux distros.
![image](https://github.com/user-attachments/assets/c08133b5-883d-4218-b11d-6057c2d16e69)

for now I think the best course of action is to close this issue, since it's not really a problem on how the application is packaged in nixpkgs, tho at the very least this issue got me to understand more about nix in general.
