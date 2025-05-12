From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Mon, 12 May 2025 15:00:10 +0000
Message-ID: <406306.c2872926910@nixpkgs.nixlore.dev>
In-Reply-To: <406306@nixpkgs.nixlore.dev>
References: <406306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406306#issuecomment-2872926910
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about just bringing back `arrow-cpp: 19.0.1` for Ceph, and getting rid of it when there's an upstream release with the fix?

Especially when the upstream bug is only 1 day old and the upstream PR is only 6 days old, not-yet-reviewed, and touches crypto, I am not very eager to pick that patch into production clusters.
