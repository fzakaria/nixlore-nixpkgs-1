From: "CallMeLaNN" <CallMeLaNN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.11 Plasma6 ISO is broken
Date: Sat, 21 Dec 2024 11:24:23 +0000
Message-ID: <363797.c2558088552@nixpkgs.nixlore.dev>
In-Reply-To: <363797@nixpkgs.nixlore.dev>
References: <363797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363797#issuecomment-2558088552
X-GitHub-Login: CallMeLaNN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mine one nvidia gtx 1060. 

Booting from nomodeset also the same, it's blank if I switch to ctrl+alt+f2. It always hang for a moment when switching to there. 
Using nomodeset, if I restart the desktop-manager svc, I can see login screen (with the word wayland at the bottom) but if I enter, it become black again with "x" at the center. 

Reproduce for a couple of times, it is consistent.
