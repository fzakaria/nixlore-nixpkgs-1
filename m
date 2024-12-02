From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: add updateScript
Date: Mon, 02 Dec 2024 01:42:55 +0000
Message-ID: <358078.c2510391441@nixpkgs.nixlore.dev>
In-Reply-To: <358078@nixpkgs.nixlore.dev>
References: <358078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358078#issuecomment-2510391441
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I did test it again locally, fully working!

I'll update the PR to also revert the use of `useFetchCargoVendor` from the the more recent update @khaneliman has contributed, confirm it still works, and then I'll push it again.
