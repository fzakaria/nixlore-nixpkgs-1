From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Mon, 19 Feb 2024 18:56:16 +0000
Message-ID: <287077.c1953024718@nixpkgs.nixlore.dev>
In-Reply-To: <287077@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#issuecomment-1953024718
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean specifically marking the combination of host darwin target mingw as broken? I didn't even know mingw worked on darwin :sweat_smile:. Marking that broken seems fine.

I can't test anything on mac, will give this a review run on x64 and make sure a few apps still work there.
