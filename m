From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Thu, 29 Feb 2024 14:31:47 +0000
Message-ID: <286522.c1971270696@nixpkgs.nixlore.dev>
In-Reply-To: <286522@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#issuecomment-1971270696
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only broken thing I noticed so far is that volume controls are borked. Which is probably due to kmix not being included, which would provide the required dbus calls.
> 
> Adding the Plasma 5 version of it seems to fix that, but has the weird side effect of showing two volume icons in the system tray for both plasma-pa and kmix.

I had the same problem, but I just reboot my PC and it worked.
