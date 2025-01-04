From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wezterm: 20240203-110809-5046fc22 -> 0-unstable-2025-01-03
Date: Sat, 04 Jan 2025 14:00:29 +0000
Message-ID: <370838.c2571312703@nixpkgs.nixlore.dev>
In-Reply-To: <370838@nixpkgs.nixlore.dev>
References: <370838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370838#issuecomment-2571312703
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We also need to decide what to do for 24.11.

I would set `knownVulnerabilities` for the stable branches, since it does seem that there are a few breaking changes in the `main` branch.
