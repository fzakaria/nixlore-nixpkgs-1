From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] rofi-unwrapped: 1.7.8 -> 1.7.9
Date: Thu, 29 May 2025 08:15:25 +0000
Message-ID: <412003.c2918666516@nixpkgs.nixlore.dev>
In-Reply-To: <412003@nixpkgs.nixlore.dev>
References: <412003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412003#issuecomment-2918666516
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update includes the fix davatorium/rofi#2124, which fixes the keybindings of `rofi-rbw` after upgrade from 24.11 to 25.05. Using this version fixes this for me.
