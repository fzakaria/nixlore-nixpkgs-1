From: "fnune" <fnune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: fix file collisions
Date: Sun, 29 Jun 2025 07:37:47 +0000
Message-ID: <420734.c3016379982@nixpkgs.nixlore.dev>
In-Reply-To: <420734@nixpkgs.nixlore.dev>
References: <420734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420734#issuecomment-3016379982
X-GitHub-Login: fnune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa I think you're right. I can't find NixOS-specific documentation but generically about FHS:

- `/usr/lib` seems to be for compiled, arch-dependent resources https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch04s06.html
- `/usr/share` is for arch-independent data https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch04s11.html
