From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui missing emoji dependency
Date: Tue, 03 Dec 2024 05:27:34 +0000
Message-ID: <361295.c2513590045@nixpkgs.nixlore.dev>
In-Reply-To: <361295@nixpkgs.nixlore.dev>
References: <361295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361295#issuecomment-2513590045
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report.

The module is also missing from upstream's pyproject.toml. (cc @tjbck).

Ideally 2 PRs needs to be made, one in nixpkgs (done in #361347), the other in open-webui (to be done).
