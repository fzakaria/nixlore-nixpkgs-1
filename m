From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Wed, 08 Jan 2025 07:55:59 +0000
Message-ID: <369915.c2576976138@nixpkgs.nixlore.dev>
In-Reply-To: <369915@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#issuecomment-2576976138
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know about your environment, but the MangoHud toggle works fine on Prism Launcher for me. All you need to do is add `pkgs.mangohud` to your environment packages. Prism Launcher will find the Vulkan manifest of MangoHud using XDG_DATA_DIRS.

I can't and don't want to speak for PolyMC in this case, as the codebases have diverged significantly.
