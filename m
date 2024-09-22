From: "Anifyuli" <Anifyuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VS Code show blank transparent dialog (Wayland) & show wrong color (X11)
Date: Sun, 22 Sep 2024 06:59:34 +0000
Message-ID: <326510.c2365615384@nixpkgs.nixlore.dev>
In-Reply-To: <326510@nixpkgs.nixlore.dev>
References: <326510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326510#issuecomment-2365615384
X-GitHub-Login: Anifyuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found for fixing wrong color in VS Code (X11 session). Just open Command Pallete, select "Preferences: Configure Runtime Arguments" & add `"force-color-profile": "srgb"` at end line before last curly brackets. I think it must default on VS Code installation in NixOS for avoid wrong color issue in X11. It looks like this
![image](https://github.com/user-attachments/assets/397a24f7-0c64-4cae-9058-1d87375a40a6)

CC : @JohnRTitor @eadwu @Synthetica9 @bobby285271
