From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grafana: 10.3.3 -> 10.4.0, explicitly declare subPackages, halve build time, reduce closure size by ~11.5%
Date: Fri, 15 Mar 2024 15:22:48 +0000
Message-ID: <292997.c1999898196@nixpkgs.nixlore.dev>
In-Reply-To: <292997@nixpkgs.nixlore.dev>
References: <292997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292997#issuecomment-1999898196
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK screw it. The tests fail again on 10.4 and I don't know why and these unbearable slow build are annoying. Grafana appears to work fine when built from branch, so I'll do the 10.4 update here.

If we want tests back, #284568 _may_ help.
