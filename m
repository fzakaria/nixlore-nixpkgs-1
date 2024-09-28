From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ups: shutdown UPS at host shutdown
Date: Sat, 28 Sep 2024 18:09:12 +0000
Message-ID: <344940.c2380852504@nixpkgs.nixlore.dev>
In-Reply-To: <344940@nixpkgs.nixlore.dev>
References: <344940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344940#issuecomment-2380852504
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest push has these changes:
* Support nullable POWERDOWNFLAG.
* Add ups-killpower.service to the new system-ups.slice, like the other ups/nut services.
