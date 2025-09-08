From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: drop deprecated Yubico packages
Date: Mon, 08 Sep 2025 16:38:34 +0000
Message-ID: <414651.c3267106868@nixpkgs.nixlore.dev>
In-Reply-To: <414651@nixpkgs.nixlore.dev>
References: <414651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414651#issuecomment-3267106868
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`yubikey-personalization` contains udev rules that are required to make `yubikey-manager` work, according to https://github.com/NixOS/nixpkgs/issues/424484.
