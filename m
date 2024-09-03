From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 2
Date: Tue, 03 Sep 2024 07:57:16 +0000
Message-ID: <335618.c2325844567@nixpkgs.nixlore.dev>
In-Reply-To: <335618@nixpkgs.nixlore.dev>
References: <335618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335618#issuecomment-2325844567
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also lib.optionalFile is not a function that exists, how did it get caught up in this treewide

I think the core issue here is that most of the changes just weren't tested, right?

With #339185 and https://github.com/NixOS/nixpkgs/pull/338859 I count at least three regressions.
