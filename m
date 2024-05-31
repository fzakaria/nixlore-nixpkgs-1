From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-23.11] Linux Hardened Kernels 2024-05-03
Date: Fri, 31 May 2024 18:37:29 +0000
Message-ID: <315413.c2142795572@nixpkgs.nixlore.dev>
In-Reply-To: <315413@nixpkgs.nixlore.dev>
References: <315413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315413#issuecomment-2142795572
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails because the 6.5 part was dropped in https://github.com/NixOS/nixpkgs/pull/315413/commits/5417b488449bae2f2469bf8225607565ff239103. Either we remove 6.5 altogether or just leave the old 6.5. This probably also applies to 6.7.
