From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.05] chicken: 5.3.0 -> 5.4.0
Date: Sun, 21 Jul 2024 15:25:07 +0000
Message-ID: <328869.c2241671284@nixpkgs.nixlore.dev>
In-Reply-To: <328869@nixpkgs.nixlore.dev>
References: <328869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328869#issuecomment-2241671284
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are we not able to separate out the CVE-2022-45145 fix? #328009 contained quite a bit of wrangling to workaround compatibility problems with the bump - just imagine a user of the stable branch having this update dropped on their production system without warning.
