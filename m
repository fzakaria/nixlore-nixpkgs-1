From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vesktop: add darwin support
Date: Thu, 30 May 2024 10:40:52 +0000
Message-ID: <313797.c2139272522@nixpkgs.nixlore.dev>
In-Reply-To: <313797@nixpkgs.nixlore.dev>
References: <313797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313797#issuecomment-2139272522
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 313797` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vesktop

Good 'ol `error: cannot link '/nix/store/...-vesktop-1.5.2/Applications/Vesktop.App/Contents/Frameworks/Electron Framework.framework/Versions/A/Resources/de.lproj/locale.pak': Operation not permitted`
