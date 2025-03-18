From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuCash reports viewer broken with nvidia on Xorg (workaround available)
Date: Tue, 18 Mar 2025 14:43:49 +0000
Message-ID: <288641.c2733513530@nixpkgs.nixlore.dev>
In-Reply-To: <288641@nixpkgs.nixlore.dev>
References: <288641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288641#issuecomment-2733513530
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@keithwjones This is not the place for Windows issues, this issue is specific to the NixOS Linux distribution.

My only advice is to make sure GnuCash is up to date by running `winget install -e --id GnuCash.GnuCash` in PowerShell as admin. You can get more help at one of these sources: https://wiki.gnucash.org/wiki/Getting_Help
