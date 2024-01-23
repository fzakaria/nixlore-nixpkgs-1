From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/pam: remove pam_cgfs
Date: Tue, 23 Jan 2024 22:58:52 +0000
Message-ID: <283283.c1907059121@nixpkgs.nixlore.dev>
In-Reply-To: <283283@nixpkgs.nixlore.dev>
References: <283283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283283#issuecomment-1907059121
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can add back if desired, but checked with upstream first if it was still necessary. They responded:
```
<adamcstephens> stgraber: Should the nix package of lxc still be including pam_cgfs.so ? It's unclear to me if it's still needed, and it looks like I missed this in the lxc 5.0 upgrade I did recently. Which also reinforces to me it may not be necessary.
<stgraber> adamcstephens: I don't think it makes sense on cgroup2 systems
```
