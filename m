From: "Sicheng-Pan" <Sicheng-Pan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Connect cannot browse device in Plasma 6
Date: Mon, 13 May 2024 06:46:02 +0000
Message-ID: <311236.c2106774844@nixpkgs.nixlore.dev>
In-Reply-To: <311236@nixpkgs.nixlore.dev>
References: <311236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311236#issuecomment-2106774844
X-GitHub-Login: Sicheng-Pan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 I've used an overlay to replace `kdePackages.kdeconnect-kde` in my system with the one in the PR. The nix path is `/nix/store/lm7sgbpfpa47n0pwzvgj50v518giiy6b-kdeconnect-kde-24.02.2`. It seems that the same error is still occurring.

May I ask if you could reproduce the same issue before the fix and resolve the issue with the fix? Or is there anything else I should overlay to make this work?
