From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.19 -> 0.4.20
Date: Tue, 14 Nov 2023 17:50:14 +0000
Message-ID: <265417.c1810815745@nixpkgs.nixlore.dev>
In-Reply-To: <265417@nixpkgs.nixlore.dev>
References: <265417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265417#issuecomment-1810815745
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff LGTM but I was waiting on 

> report to upstream

for the test failure. A decent number of folks use Intel CPUs so IMHO we might as well get ahead of this build failure. I propose that we report upstream and then add the test to `disabledTests` with a code comment linking to the upstream issue.
