From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovn: fix missing ovsdb binaries
Date: Thu, 09 Jan 2025 22:13:52 +0000
Message-ID: <372478.c2581341548@nixpkgs.nixlore.dev>
In-Reply-To: <372478@nixpkgs.nixlore.dev>
References: <372478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372478#issuecomment-2581341548
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feels a bit wrong, since we also have an openvswitch package, but if ovn expects these here we'll go with it. I originally tried to use our openvswitch directly, but failed. :/
