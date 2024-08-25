From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openshot-qt fails to generate video
Date: Sun, 25 Aug 2024 21:03:33 +0000
Message-ID: <333472.c2308992839@nixpkgs.nixlore.dev>
In-Reply-To: <333472@nixpkgs.nixlore.dev>
References: <333472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333472#issuecomment-2308992839
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I have this issue as well, I only get sound no video. stdout gets a bunch of `Frame AVERROR_EOF`, so it would be related to that issue: https://github.com/OpenShot/openshot-qt/issues/5419, which [has been fixed](https://github.com/OpenShot/openshot-qt/issues/5419#issuecomment-1952579492) upstream.
