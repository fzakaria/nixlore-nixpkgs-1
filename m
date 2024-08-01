From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Thu, 01 Aug 2024 15:34:52 +0000
Message-ID: <326272.c2263372095@nixpkgs.nixlore.dev>
In-Reply-To: <326272@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#issuecomment-2263372095
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador @jtojnar 

Just wanted to ping again, to see if there's anything else I can do or if this can be merged? I think @gador was happy with the current state and at least I think I addressed everything @jtojnar mentioned. But no hurry if anyone of you still needs more time to take a closer look at this.

In fact, I did just push two (in my view) very minor changes. The force push was just to flip the commit order and have the changes in `maintainer-list.nix` as the first commit (as requested in the contribution guidelines). I left the two actual changes as two separate commits, so that it is easier to see what I did; let me know if I should squash them. Quick summary of the two new commits:

* The first one adds a filter in the `src` definition of the `wrapperLib` derivation to avoid unnecessary files in the corresponding nix store path.
* The second commit uses the `name` attribute to (imho) improve the names of the generated store paths slightly.
