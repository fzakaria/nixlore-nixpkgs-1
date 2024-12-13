From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.5.7 -> 0.5.8
Date: Fri, 13 Dec 2024 06:52:46 +0000
Message-ID: <364694.c2540676855@nixpkgs.nixlore.dev>
In-Reply-To: <364694@nixpkgs.nixlore.dev>
References: <364694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364694#issuecomment-2540676855
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage this is not issue about this pr, but many people thinks uv isn't updated (because It doesn't on master), and I targeted `staging` at first pr(0.4 -> 0.5) because 24.11 release schedule restricted breaking release. 24.11 released now and maybe this pr can target master?

You are right, but since the original update done in `staging`, it was easier to queue all the next one in `staging[-next]` too.
Once this cycle is over, we will resume updating `uv` on `master`.
