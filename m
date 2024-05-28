From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Tue, 28 May 2024 01:14:23 +0000
Message-ID: <295107.c2134194160@nixpkgs.nixlore.dev>
In-Reply-To: <295107@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#issuecomment-2134194160
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you need to either compile monado with basalt, so you would need to override the derivation to add the package to the build inputs, or set the env var `VIT_SYSTEM_LIBRARY_PATH` as described here <https://gitlab.freedesktop.org/mateosss/basalt#usage>.
