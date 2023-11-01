From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [23.05] freetube: fix build, use electron_27
Date: Wed, 01 Nov 2023 22:21:02 +0000
Message-ID: <264785.c1789769600@nixpkgs.nixlore.dev>
In-Reply-To: <264785@nixpkgs.nixlore.dev>
References: <264785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264785#issuecomment-1789769600
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, on one of my systems this re-introduced the "blank/black screen after 5 seconds" again.

That's https://github.com/FreeTubeApp/FreeTube/issues/3953 and it relates to Wayland setups.

I fixed the PR by using electron_27, to match upstream.
