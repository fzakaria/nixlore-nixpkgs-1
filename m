From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kmscon: prevents entering the desktop environment
Date: Tue, 25 Nov 2025 21:53:32 +0000
Message-ID: <385497.c3577733939@nixpkgs.nixlore.dev>
In-Reply-To: <385497@nixpkgs.nixlore.dev>
References: <385497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385497#issuecomment-3577733939
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Something similar has just started impacting one of my machines, I can't launch hyprland unless I remove/stop kmscon and sddm as they have /dev/card busy.
> 
> It only affects my desktop with an AMD GPU and not the other desktop with integrated Intel or the laptop with Intel. So it could be a change in GPU drivers?

The version in nixpkgs doesn't have it, but in newer versions you will have to execute your session using `kmscon-launch-gui`
