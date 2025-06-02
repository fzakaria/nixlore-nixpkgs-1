From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] pencil2d: add ffmpeg dependency; fix build id
Date: Mon, 02 Jun 2025 10:05:21 +0000
Message-ID: <413189.c2929806722@nixpkgs.nixlore.dev>
In-Reply-To: <413189@nixpkgs.nixlore.dev>
References: <413189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413189#issuecomment-2929806722
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until #411080 was merged, pencild2d was effectively broken due to an oversight in my packaging. I believe this should be merged ASAP, as pencil2d ended up in a release in this broken state.
