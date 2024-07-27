From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Fix race in parallel build
Date: Sat, 27 Jul 2024 05:28:56 +0000
Message-ID: <328847.c2253781897@nixpkgs.nixlore.dev>
In-Reply-To: <328847@nixpkgs.nixlore.dev>
References: <328847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328847#issuecomment-2253781897
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a new more packager friendly comment in the code, and replaced the patch with a `preBuild` step that achieves the same result. The analysis in the original commit message is removed because it belongs in the upstream bug discussion.
