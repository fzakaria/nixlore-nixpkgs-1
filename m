From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] power-profiles-daemon: 0.22 -> 0.23
Date: Sat, 14 Sep 2024 15:44:48 +0000
Message-ID: <341800.r2304670530@nixpkgs.nixlore.dev>
In-Reply-To: <341800@nixpkgs.nixlore.dev>
References: <341800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341800#pullrequestreview-2304670530
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested locally, works fine for me.

The release is mostly a bugfix for AMD pstate-related bugs. I don't have any AMD hardware to try that out though.

Diff: https://gitlab.freedesktop.org/upower/power-profiles-daemon/-/compare/0.21...0.22?from_project_id=6840&straight=false

Reviewed-by: picnoir <picnoir@users.noreply.github.com>
