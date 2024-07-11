From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pt2-clone: fix NixOS test failure due to whitespace in icon name
Date: Thu, 11 Jul 2024 09:33:03 +0000
Message-ID: <326267.c2222468578@nixpkgs.nixlore.dev>
In-Reply-To: <326267@nixpkgs.nixlore.dev>
References: <326267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326267#issuecomment-2222468578
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I've looked at the scripts that build the icon cache and it seems like it's actually gtk-icon-cache itself that's broken. Oh well.
