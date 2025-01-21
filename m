From: "rober-m" <rober-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: Unable to start on amd64
Date: Tue, 21 Jan 2025 12:55:09 +0000
Message-ID: <374645.c2604660124@nixpkgs.nixlore.dev>
In-Reply-To: <374645@nixpkgs.nixlore.dev>
References: <374645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374645#issuecomment-2604660124
X-GitHub-Login: rober-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've contacted their support, they told me while they don't directly support nixos and any non-official package, they have the following steps I can try:
> 
> ```
> cd ~/.cache/Proton && rm -rf VPN
> cd ~/.config/Proton && rm -rf VPN
> ```
> 
> And those actually solved my issues, they GUI is back!!

It didn't work for me :(

**Edit:**
I can't explain why, but it worked after restarting the laptop
