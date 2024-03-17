From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: 5.20 -> 5.21.0
Date: Sun, 17 Mar 2024 00:20:06 +0000
Message-ID: <296439.c2002201468@nixpkgs.nixlore.dev>
In-Reply-To: <296439@nixpkgs.nixlore.dev>
References: <296439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296439#issuecomment-2002201468
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I realize it could be disruptive but it also feels duplicative to have both lxd and incus. I’ve also continued (and will continue) to progress the support for incus but am not updating lxd. If enough people are fine with lxd as is and don’t care about the improvements maybe we can just leave it. I do find that incus fits nixos a bit better given their focus on being distro-agnostic, while lxd is really only focused on supporting snap environments. That said lxd has worked well enough for other distributions.
