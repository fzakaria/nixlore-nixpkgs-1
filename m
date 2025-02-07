From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] cargo-lambda: move to pkgs/by-name, small refactorings
Date: Fri, 07 Feb 2025 18:09:31 +0000
Message-ID: <380155.c2643660095@nixpkgs.nixlore.dev>
In-Reply-To: <380155@nixpkgs.nixlore.dev>
References: <380155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380155#issuecomment-2643660095
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer This backports everything from #379874 except the darwin fix, which isn't necessary on 24.11 as the download test already was completely disabled here, and the second failing test doesn't exist in 1.5.0. Let me know if the update to 1.6.2 should be included in the backport, in which case I will cherry-pick that update as well and include the darwin fix commit again.
