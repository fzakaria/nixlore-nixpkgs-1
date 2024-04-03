From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptouch-print: 1.4.3 -> 1.5-unstable-2024-02-11
Date: Wed, 03 Apr 2024 09:39:06 +0000
Message-ID: <300353.r1976146910@nixpkgs.nixlore.dev>
In-Reply-To: <300353@nixpkgs.nixlore.dev>
References: <300353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300353#pullrequestreview-1976146910
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Look into the dependencies that cmake is complaining about, and potentially reorder the things that are a bit messy. Other than that, nice work! This does indeed build, though i don't have the hardware to test this in the wild so i can just go off of logs.
