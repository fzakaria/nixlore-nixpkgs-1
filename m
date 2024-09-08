From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/renovate: set service type to simple
Date: Sun, 08 Sep 2024 16:29:06 +0000
Message-ID: <334557.r2288567955@nixpkgs.nixlore.dev>
In-Reply-To: <334557@nixpkgs.nixlore.dev>
References: <334557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334557#pullrequestreview-2288567955
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

My understanding is that the benefit of oneshot here is that it's blocking, meaning services specified as `After` wouldn't run until this exits, which is the behavior I think is most desirable.

Is there a reason you'd want this not to be blocked to motivate this change?
