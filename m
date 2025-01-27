From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Use ISO from Archive.org for ut1999 instead of buying GOG release
Date: Mon, 27 Jan 2025 16:47:29 +0000
Message-ID: <366387.c2616338312@nixpkgs.nixlore.dev>
In-Reply-To: <366387@nixpkgs.nixlore.dev>
References: <366387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366387#issuecomment-2616338312
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron Not quite sure how to do that, as I don't know where to get that required file, except from archive.org, where the setup.exe has the wrong checksum. :/

Following the manual installation instructions from old ut with the linked iso image does work though, so this looks quite promising. Also packing the resources into the application bundle like the script here does works fine, so this is likely a simple build issue.

Comparing those install instructions with this script, this is missing unpacking the map files on macOS - probably not more than that, so quite simple to add.

I would gladly fix the shell scripts, but seem to hang on technicalities. :-/
