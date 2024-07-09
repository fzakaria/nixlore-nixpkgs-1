From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvswitch: 3.3.0 -> 3.3.1
Date: Tue, 09 Jul 2024 15:33:31 +0000
Message-ID: <325259.r2166682640@nixpkgs.nixlore.dev>
In-Reply-To: <325259@nixpkgs.nixlore.dev>
References: <325259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325259#pullrequestreview-2166682640
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`./patches/fix-python313.patch` fails to apply cleanly and if that is removed the testsuite fails.
