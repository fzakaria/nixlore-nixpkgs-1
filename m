From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: failed to load steamui.so
Date: Sat, 29 Mar 2025 21:03:01 +0000
Message-ID: <388721.c2764241619@nixpkgs.nixlore.dev>
In-Reply-To: <388721@nixpkgs.nixlore.dev>
References: <388721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388721#issuecomment-2764241619
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm @julius-boettger config reproduces the issue and with my recent nixpkgs-unstable branch `5e5402ecbcb27af32284d4a62553c019a3a49ea6` I'm still getting error message. I tried to use `nixos-24.11` branch specifically for steam package and in this case the problem is gone and UI loads fine.
