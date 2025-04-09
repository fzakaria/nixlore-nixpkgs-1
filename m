From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openjdk24: init at 24+36
Date: Wed, 09 Apr 2025 15:25:33 +0000
Message-ID: <397129.c2790109511@nixpkgs.nixlore.dev>
In-Reply-To: <397129@nixpkgs.nixlore.dev>
References: <397129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397129#issuecomment-2790109511
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The rebuild count is huge.

Perhaps it'd go down if you make the `FIXME: Man directory nowhere to be found in openjdk24` part optional in a way that other versions don't appear to be changed?
