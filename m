From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Sun, 15 Sep 2024 17:14:46 +0000
Message-ID: <341596.c2351683951@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2351683951
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we’re also not super clear on the risk of using `zfs_unstable`, either.

Naming it zfs_master instead would be much clearer IMO, specially coming from a NixOS perspective of master meaning the actual latest commit from upstream (unlike e.g. nixos-unstable which does actually have a fairly decent amount of guarantees)

---

Then again, perhaps we should make sure to only advance `zfs_unstable` to commits without e.g. failing tests upstream.
