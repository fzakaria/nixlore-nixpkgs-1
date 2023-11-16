From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 254.6 -> 255.2
Date: Thu, 16 Nov 2023 09:54:59 +0000
Message-ID: <265951.c1814118914@nixpkgs.nixlore.dev>
In-Reply-To: <265951@nixpkgs.nixlore.dev>
References: <265951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265951#issuecomment-1814118914
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this target `staging`?

It should.

For early testing, however, targeting master is easier because more things are cached afaik. 

If we go the systemd-next route, we can merge this into master.
