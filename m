From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus : Added openvswitch integration to incus service
Date: Tue, 12 Mar 2024 00:45:06 +0000
Message-ID: <294754.c1989705751@nixpkgs.nixlore.dev>
In-Reply-To: <294754@nixpkgs.nixlore.dev>
References: <294754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294754#issuecomment-1989705751
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good, but unfortunately you'll need to make one more change. The commit message will need to be reworded to meet convention. https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions

Perhaps something like:

> nixos/incus: add openvswitch support
