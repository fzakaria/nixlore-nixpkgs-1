From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package `nodePackages.rollup` failed to execute, NixOS 23.11
Date: Fri, 10 Oct 2025 22:48:46 +0000
Message-ID: <294183.c3392516509@nixpkgs.nixlore.dev>
In-Reply-To: <294183@nixpkgs.nixlore.dev>
References: <294183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294183#issuecomment-3392516509
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to package BloodHound-CE for NixOS but i cannot get it working because the package relies on rollup. 

Now that rollup got removed in PR https://github.com/NixOS/nixpkgs/pull/402567 I cannot seem to get this to work.

Maybe it would have been a better idea to try to fix the rollup package instead of removing it entirely.
