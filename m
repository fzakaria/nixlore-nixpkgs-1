From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix build in macOS sandbox
Date: Wed, 08 May 2024 08:22:46 +0000
Message-ID: <308830.c2100023063@nixpkgs.nixlore.dev>
In-Reply-To: <308830@nixpkgs.nixlore.dev>
References: <308830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308830#issuecomment-2100023063
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmh, on `master` I get the warning nudging me to use `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM` still - due to shadow not being available in the requested `hostPlatform` - same on staging. Is this something that's queued in another PR?
