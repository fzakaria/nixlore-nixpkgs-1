From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrpc: 3.4.0 -> 3.5.0; add systemd user service
Date: Wed, 30 Oct 2024 06:17:51 +0000
Message-ID: <351774.c2445964733@nixpkgs.nixlore.dev>
In-Reply-To: <351774@nixpkgs.nixlore.dev>
References: <351774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351774#issuecomment-2445964733
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After bisecting, I found that f142a768 (linux_6_6: 6.6.56 -> 6.6.57) (if I use kernel 6.6) or 0dffe837 (linux_6_1: 6.1.112 -> 6.1.113) (if I use kernel 6.1) is the problematic commit. @NotAShelf Could you please tell me your kernel version?
