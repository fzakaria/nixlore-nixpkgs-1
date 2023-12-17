From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maptool: 1.13.2 -> 1.14.3
Date: Sun, 17 Dec 2023 01:27:04 +0000
Message-ID: <274378.c1859006660@nixpkgs.nixlore.dev>
In-Reply-To: <274378@nixpkgs.nixlore.dev>
References: <274378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274378#issuecomment-1859006660
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The policy is notoriously vaguely worded and it's something we need to change. Generally, there should be a good reason to backport a bump - it fixes particular bugs that people are encountering or there is a security fix (even then, we often prefer to backport patches). The main thing is that it should have a very low probability of breaking anything. This release appears to add a lot of features and otherwise make a whole boatload of changes. Users of the stable branch need to be able to pull updates knowing that they're extremely unlikely to be adversely affected by it.
