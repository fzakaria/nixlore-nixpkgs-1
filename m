From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyverno-chainsaw: init at 0.1.7
Date: Tue, 05 Mar 2024 19:42:32 +0000
Message-ID: <292144.c1979507368@nixpkgs.nixlore.dev>
In-Reply-To: <292144@nixpkgs.nixlore.dev>
References: <292144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292144#issuecomment-1979507368
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sanskarzz I remember you asking about auto updating this package in the future, possibly via @r-ryantm. If you are still interested I'd like to recommend reading about [`passthru.updateScript`](https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript) and especially the tip on the `nix-update-script`. Hope this helps...
