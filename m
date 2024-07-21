From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcpkg: make builtin-baseline work
Date: Sun, 21 Jul 2024 23:58:44 +0000
Message-ID: <328937.c2241822439@nixpkgs.nixlore.dev>
In-Reply-To: <328937@nixpkgs.nixlore.dev>
References: <328937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328937#issuecomment-2241822439
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quick question: does this baseline support allow specifying any arbitrary baseline?

No. At the moment, the vcpkg package’s version is `2024.06.15` which corresponds to commit `f7423ee180c4b7f40d43402c2feb3859161ef625`. That means that you can use `f7423ee180c4b7f40d43402c2feb3859161ef625` or any of its ancestors as the baseline. You can’t use any commits that are newer than that one, and you can’t use any commits that aren’t in vcpkg’s `master` branch.
