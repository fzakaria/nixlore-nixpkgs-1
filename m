From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron-{bin,source,chromedriver}_35: init at 35.0.3
Date: Tue, 11 Mar 2025 10:23:08 +0000
Message-ID: <387294.c2713547547@nixpkgs.nixlore.dev>
In-Reply-To: <387294@nixpkgs.nixlore.dev>
References: <387294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387294#issuecomment-2713547547
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we should be using `gnChromium` (an override of `gn` that is used to execute the listed `buildTargets`). Unfortunately it is not exposed directly.

IMO ideally, in the `chromium/common.nix` file, `gnChromium` should be put inside `nativeBuildInputs` instead of just string-iterpolating it.
