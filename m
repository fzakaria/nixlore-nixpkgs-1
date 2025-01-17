From: "42willow" <42willow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightburn: fix qt version incompatibility
Date: Fri, 17 Jan 2025 10:36:34 +0000
Message-ID: <372918.c2597942754@nixpkgs.nixlore.dev>
In-Reply-To: <372918@nixpkgs.nixlore.dev>
References: <372918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372918#issuecomment-2597942754
X-GitHub-Login: 42willow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried with the appimage, same issue:
https://github.com/42willow/flake/blob/783a2d3b6f2a88946eb49d53c90146a092b4bfe1/modules/home/programs/gui/lightburn.nix

I imported the device profile from windows, and it seems to find the expressif device in the console - it just won't connect
my user is in the `dialout` group so I should have unprivileged access
![image](https://github.com/user-attachments/assets/30060d5a-e634-4579-b9fb-49c6eae73e55)

I'll try again tomorrow on xorg instead of xwayland but I'm not sure it'd make a difference, if you have any suggestions please let me know :)
