From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.2.2 -> 1.3.0
Date: Fri, 24 Nov 2023 10:57:15 +0000
Message-ID: <269392.c1825500021@nixpkgs.nixlore.dev>
In-Reply-To: <269392@nixpkgs.nixlore.dev>
References: <269392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269392#issuecomment-1825500021
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nit: standard commit naming would be libbpf: 1.2.2 -> 1.3.0

Ugh, I wasn't sure and thought I checked but I guess I checked wrong :/ fixed.

I've caught a glimpse of aarch64 bpf test failing in the check summary just as I updated this, but didn't manage to click in time, and apparently wouldn't find the old check if my life depended on it so I'll just wait for ofborg to fail again and have a look.
The tests used to pass recently, so there's been a regression somewhere -- I doubt it's related to this PR but I'll have a look tomorrow.
