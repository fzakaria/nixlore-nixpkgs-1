From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-packages: move to new cargo fetcher
Date: Mon, 18 Nov 2024 02:19:29 +0000
Message-ID: <356539.c2481790700@nixpkgs.nixlore.dev>
In-Reply-To: <356539@nixpkgs.nixlore.dev>
References: <356539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356539#issuecomment-2481790700
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't "stop" you, nix update just isn't compatible with it since it's a new fetcher. See https://github.com/Mic92/nix-update/issues/298, adding support should be one PR away
