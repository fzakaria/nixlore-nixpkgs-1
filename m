From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `google-chrome` rendering broken on wayland, version M124 (124.0.6367.60)
Date: Mon, 22 Apr 2024 15:27:15 +0000
Message-ID: <306010.c2069887085@nixpkgs.nixlore.dev>
In-Reply-To: <306010@nixpkgs.nixlore.dev>
References: <306010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306010#issuecomment-2069887085
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please do update the Chromium package as soon as the fix lands in a release, since google-chrome package inherits its version from Chromium.

As I said in my previous comment we already include a fix for this in the `chromium` package: https://github.com/NixOS/nixpkgs/commit/fb10ea41b2a080cb4ecac34aa12cf056d8d3f90e
