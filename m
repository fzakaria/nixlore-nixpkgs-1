From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: 3.1.50 to 3.1.57
Date: Thu, 03 Apr 2025 06:50:19 +0000
Message-ID: <395661.c2774657622@nixpkgs.nixlore.dev>
In-Reply-To: <395661@nixpkgs.nixlore.dev>
References: <395661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395661#issuecomment-2774657622
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll have to target the `master` (or a `release` branch, I'm not *too* well versed in how these things work) branch in your PR. Once merged, this can be potentially backported to `24.11`.
See the [failed CI job](https://github.com/NixOS/nixpkgs/actions/runs/14235232253/job/39893241791?pr=395661) for more details.
