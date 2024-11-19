From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx: add graphviz to the check inputs make checks pass
Date: Tue, 19 Nov 2024 09:48:20 +0000
Message-ID: <356511.c2485200858@nixpkgs.nixlore.dev>
In-Reply-To: <356511@nixpkgs.nixlore.dev>
References: <356511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356511#issuecomment-2485200858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is triggering an infinite recursion. Maybe graphviz or a dep of it is building its doc with sphinx. Can we patch out the requirement for graphviz in sphinx?
