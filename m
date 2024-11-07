From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cantata: pin to ffmpeg_6; move to by-name; mark darwin as badPlatform
Date: Thu, 07 Nov 2024 00:21:35 +0000
Message-ID: <353982.c2461068230@nixpkgs.nixlore.dev>
In-Reply-To: <353982@nixpkgs.nixlore.dev>
References: <353982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353982#issuecomment-2461068230
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just looks like some dependencies might need to get shifted around to get around their being marked badPlatforms on darwin. (Not expecting you to have to enable darwin support in this PR so I wouldn't worry about it right now)
