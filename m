From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeefPlugins.waveform-seekbar: init at 0-unstable-2024-11-13
Date: Thu, 03 Jul 2025 20:02:54 +0000
Message-ID: <391936.r2984498062@nixpkgs.nixlore.dev>
In-Reply-To: <391936@nixpkgs.nixlore.dev>
References: <391936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391936#pullrequestreview-2984498062
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You checked "Tested, as applicable: ", but there are no package tests (passthru tests), so this doesn't apply. The `checkPhase` is part of the *build*.
