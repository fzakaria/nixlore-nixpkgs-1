From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-allauth: 0.61.1 -> 0.63.0
Date: Sat, 29 Jun 2024 07:25:14 +0000
Message-ID: <306556.c2198025588@nixpkgs.nixlore.dev>
In-Reply-To: <306556@nixpkgs.nixlore.dev>
References: <306556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306556#issuecomment-2198025588
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unmerged PRs shouldn't be fetchpatched anyway, because the URLs aren't stable.  So you can vendor versions of the two patches with conflicts resolved.
