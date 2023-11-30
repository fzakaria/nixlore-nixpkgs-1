From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] [DO NOT MERGE] Temporary Plasma 6 integration branch
Date: Thu, 30 Nov 2023 09:58:14 +0000
Message-ID: <266868.c1833439519@nixpkgs.nixlore.dev>
In-Reply-To: <266868@nixpkgs.nixlore.dev>
References: <266868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266868#issuecomment-1833439519
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are mostly co-installable, but we also should really not be installing most of them into the same profile - we should be adding missing bits to the wrappers instead if necessary, so file level conflicts aren't really a problem. I haven't really tried to get Qt6 apps on Plasma 5 working well, but Qt5 apps on Plasma 6 already work just fine (with Plasma 6 themes built for both Qt5 and Qt6).
