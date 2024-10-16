From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyload-ng: drop js2py due to CVE-2024-28397
Date: Wed, 16 Oct 2024 01:16:26 +0000
Message-ID: <348917.c2415500699@nixpkgs.nixlore.dev>
In-Reply-To: <348917@nixpkgs.nixlore.dev>
References: <348917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348917#issuecomment-2415500699
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I misread the advisory as suggesting there was a patched version of `js2py`. Perhaps we should instead just mark `js2py` with `knownVulnerabilities` on both unstable and 24.05.
