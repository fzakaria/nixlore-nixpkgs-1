From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit{,hub}: add tag argument
Date: Fri, 27 Dec 2024 13:27:14 +0000
Message-ID: <355973.c2563701845@nixpkgs.nixlore.dev>
In-Reply-To: <355973@nixpkgs.nixlore.dev>
References: <355973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355973#issuecomment-2563701845
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `meta.changelog` using it is fine personally (see https://github.com/NixOS/nixpkgs/issues/336454 for previous discussion), but I recognize I may be in a minority there. Just seems like we shouldn’t break the interface when using `tag`. Not sure if I’ll have time to send a PR or not. I worry a bit about the amount of duplication this will cause across forge fetchers; feels like we ought to have some kind of wrapper that handles the common arguments.
