From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxc/container: fix useDhcp with veth
Date: Wed, 27 Nov 2024 21:33:17 +0000
Message-ID: <358806.c2504802009@nixpkgs.nixlore.dev>
In-Reply-To: <358806@nixpkgs.nixlore.dev>
References: <358806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358806#issuecomment-2504802009
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anything else that might need corrections now?

No, I think this should be sufficient. I originally was going to modify the regular 99 ethernet network unit, but this is probably a bit cleaner and allows for supporting of physical as well.
