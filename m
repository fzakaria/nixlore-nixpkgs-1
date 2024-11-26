From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: Remove the nvim-cmp dependency on cmp-sources
Date: Tue, 26 Nov 2024 15:12:06 +0000
Message-ID: <358809.c2501082681@nixpkgs.nixlore.dev>
In-Reply-To: <358809@nixpkgs.nixlore.dev>
References: <358809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358809#issuecomment-2501082681
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to merge so we can handle testing these differently outside of build checks. Should probably just create test cases where we provide nvim-cmp and blink-compat to verify they work.
