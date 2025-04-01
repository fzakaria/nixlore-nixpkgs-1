From: "sebastianrasor" <sebastianrasor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Tue, 01 Apr 2025 05:48:26 +0000
Message-ID: <392837.c2768164960@nixpkgs.nixlore.dev>
In-Reply-To: <392837@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#issuecomment-2768164960
X-GitHub-Login: sebastianrasor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/thefossguy/nixpkgs/blob/a793ee3962cf3be3d0e9ed1022147ea9cd34eea9/nixos/modules/services/desktop-managers/cosmic.nix#L131-L140

I don't think these "good to have defaults" should be included. For example, Avahi adds nearly a whole watt of idle usage to my system. I think it should be up to end-users to explicitly enable each of these "good to have" options if they'd like to have them enabled, rather than choosing to enable it for them because you think they're "good to have."
