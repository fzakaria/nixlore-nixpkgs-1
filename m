From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to connect to gpclient on nixos unstable
Date: Mon, 09 Dec 2024 01:42:30 +0000
Message-ID: <363340.c2526608216@nixpkgs.nixlore.dev>
In-Reply-To: <363340@nixpkgs.nixlore.dev>
References: <363340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363340#issuecomment-2526608216
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the AUR uses the old V1 version of globalprotect-openconnect.

https://archlinux.org/packages/extra/x86_64/globalprotect-openconnect/

NixOS adopted V2 which might have a bug. We brought back V1 recently.

https://github.com/NixOS/nixpkgs/pull/355758

You may want to open an issue on the upstream project or go back to V1.
