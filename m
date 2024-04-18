From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] handheld-daemon-ui: init at 3.2.3
Date: Thu, 18 Apr 2024 15:47:31 +0000
Message-ID: <305027.c2064312551@nixpkgs.nixlore.dev>
In-Reply-To: <305027@nixpkgs.nixlore.dev>
References: <305027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305027#issuecomment-2064312551
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was surprised to see an AppImage and did some digging:

- Looks like there's a [current movement to make native nixpkgs](https://github.com/NixOS/nixpkgs/issues/296939) for things that were previously AppImages
- Here's a [sample PR](https://github.com/NixOS/nixpkgs/pull/303638/) packaging an electron-builder app for Nix.
