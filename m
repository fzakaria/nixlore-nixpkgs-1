From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] psst: Fix autoupdate script
Date: Sat, 16 Mar 2024 15:49:48 +0000
Message-ID: <296428.r1941082832@nixpkgs.nixlore.dev>
In-Reply-To: <296428@nixpkgs.nixlore.dev>
References: <296428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296428#pullrequestreview-1941082832
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Script looks fine. I'd do a separate call to fetch `rev` and use the same code path to fetch the date, but that's not a necessary change.

As for the course of action with the current, erroneous, version in the package I think you should update it to the correct one in this PR.

@r-ryantm should only open a PR if there's an actual change after running the update script.

Reviewed-by: ambroisie <ambroisie@users.noreply.github.com>
