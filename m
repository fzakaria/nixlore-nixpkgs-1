From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.proton-vpn-network-manager: 0.5.2 -> 0.6.3
Date: Fri, 20 Sep 2024 12:08:59 +0000
Message-ID: <343208.c2363577978@nixpkgs.nixlore.dev>
In-Reply-To: <343208@nixpkgs.nixlore.dev>
References: <343208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343208#issuecomment-2363577978
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I don't think these modules are used anywhere else in nixpkgs, so we might should drop them in another commit/pr, WDYT?

Technically I'm for it. The only issue is if someone was using those 2 packages, we will break their setup during the update with no warning.
