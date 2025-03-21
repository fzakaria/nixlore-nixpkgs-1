From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/incus ensure br_netfilter module is enabled
Date: Fri, 21 Mar 2025 14:27:16 +0000
Message-ID: <391390.c2743533253@nixpkgs.nixlore.dev>
In-Reply-To: <391390@nixpkgs.nixlore.dev>
References: <391390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391390#issuecomment-2743533253
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this is already loaded in my dev system. Maybe incus is loading it by itself? Either way this doesn't seem to hurt anything. 

container tests on aarch64-linux
/nix/store/9ykhz7dh704fhikk9vhwjscj3gdff0li-vm-test-run-incus
