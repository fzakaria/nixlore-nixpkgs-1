From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: fix missing strptime build error
Date: Fri, 03 Jan 2025 15:10:22 +0000
Message-ID: <370448.r2529240665@nixpkgs.nixlore.dev>
In-Reply-To: <370448@nixpkgs.nixlore.dev>
References: <370448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370448#pullrequestreview-2529240665
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

A brief research surfaced https://gitlab.onelab.info/gmsh/gmsh/-/commit/018fbf28dcb1981bdee8e76a79462610389d3b26 and https://gitlab.onelab.info/gmsh/gmsh/-/commit/7d5094fb0a5245cb435afd3f3e8c35e2ecfe70fd as the potential fix, couldn't we just `fetchpatch` those instead of the big patch?
