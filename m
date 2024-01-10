From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Wed, 10 Jan 2024 08:38:50 +0000
Message-ID: <279879.c1884406461@nixpkgs.nixlore.dev>
In-Reply-To: <279879@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#issuecomment-1884406461
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not a fan of introducing libraries, that upstream hasn't touched in 7–10 years, that also show lack of compat with recent Python and common libraries like pyyaml.

As suggested by @vncsb in the previous PR, we could keep the 4 libraries that are from the same author internal in `netexec` (e.g. keeping in the same directory), by not exposing them to `python-modules`, while still keeping the improvements (separate files with metadata, testing where possible, etc).
