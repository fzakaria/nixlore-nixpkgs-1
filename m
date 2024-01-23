From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Tue, 23 Jan 2024 18:05:50 +0000
Message-ID: <282034.rc1463731543@nixpkgs.nixlore.dev>
In-Reply-To: <282034.rc1463329833@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev> <282034.rc1463329833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#discussion_r1463731543
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pmix/default.nix b/pkgs/development/libraries/pmix/default.nix

> (which is also more likely to break with updates).

Which might be preferable to a silent a silent failure or a deferred failure in downstream packages. I can take it on myself to open a PR to discuss this later, if you're not inclined to rn
