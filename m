From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radarr: 5.11.0.9244 -> 5.14.0.9383
Date: Mon, 28 Oct 2024 11:54:50 +0000
Message-ID: <351770.c2441375709@nixpkgs.nixlore.dev>
In-Reply-To: <351770@nixpkgs.nixlore.dev>
References: <351770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351770#issuecomment-2441375709
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [failed passthru test on Intel MacOS](https://github.com/NixOS/nixpkgs/pull/351770/checks?check_run_id=32140071446) is interesting: somehow it seems to depend on `append-initrd-secrets`, which can't run on that platform. It would take some digging to figure out why that dependency is there.
