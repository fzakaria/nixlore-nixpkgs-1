From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.click
Date: Mon, 27 Nov 2023 07:11:20 +0000
Message-ID: <269506.c1827247953@nixpkgs.nixlore.dev>
In-Reply-To: <269506@nixpkgs.nixlore.dev>
References: <269506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269506#issuecomment-1827247953
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this darwin specific? Or shall we disable the test unconditionally.

It is not Darwin specific. It is filesystem specific. Personally, I ran into this issue on NixOS on ZFS (with `utf8only`). So either disable the test unconditionally, or wait for the upstream to fix the test.
