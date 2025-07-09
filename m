From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brltty: fix cross-compilation issues
Date: Wed, 09 Jul 2025 10:37:28 +0000
Message-ID: <423545.c3052129055@nixpkgs.nixlore.dev>
In-Reply-To: <423545@nixpkgs.nixlore.dev>
References: <423545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423545#issuecomment-3052129055
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Splitting outputs only really makes sense if there are reverse dependencies that need one output but not another. Only `orca` depends on `brltty`, which means the benefit of such a split is small. I won't stop you from pursuing that, but it will only help reduce the system size of systems that have orca installed, and not by much.
