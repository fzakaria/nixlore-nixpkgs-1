From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: Add alsaDisableSuspension option
Date: Thu, 31 Oct 2024 09:08:10 +0000
Message-ID: <342793.c2449375010@nixpkgs.nixlore.dev>
In-Reply-To: <342793@nixpkgs.nixlore.dev>
References: <342793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342793#issuecomment-2449375010
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, lost track of this. My take on this is weird: I get why the option can be useful, but I also don't want to have options for every possible hardware quirk out there. Ideally we'd quirk those at Wireplumber or even ACP/UCM level...
