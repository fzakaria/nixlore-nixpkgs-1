From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal_1_14: drop
Date: Thu, 03 Apr 2025 13:19:26 +0000
Message-ID: <395500.c2775766065@nixpkgs.nixlore.dev>
In-Reply-To: <395500@nixpkgs.nixlore.dev>
References: <395500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395500#issuecomment-2775766065
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that's a good reason to keep 1.14 for now. Not sure when `wait_readable` will be merged but it's also a blocker for https://github.com/phil294/AHK_X11/issues/89#issuecomment-2671618556 (which builds with 1.14 but not 1.15)
