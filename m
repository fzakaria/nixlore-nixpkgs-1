From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-comp: remove useXWayland option
Date: Sun, 06 Apr 2025 17:18:32 +0000
Message-ID: <395817.c2781519428@nixpkgs.nixlore.dev>
In-Reply-To: <395817@nixpkgs.nixlore.dev>
References: <395817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395817#issuecomment-2781519428
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I sort of understand the concern here, is there an expectation that system-level packages work outside of NixOS

My point of view is that the packages that we provide should work as it is, unless it really requires hack that are specific for NixOS. A lot of users do use Nix to install packages and also system level packages with Nix outside of NixOS (by also utilising home-manager for example...).

I suppose I am too much focused on "NOT relying" user environment at all.

I will leave the judgement to cosmic maintainers... If cosmic-comp can just work with having xwayland in the user environment and not in a wrapper env, my comments are "explicitly" non blocking.
