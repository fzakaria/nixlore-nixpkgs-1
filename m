From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.chart-studio: Remove nose dependency
Date: Fri, 26 Jul 2024 20:23:13 +0000
Message-ID: <330248.r2202702202@nixpkgs.nixlore.dev>
In-Reply-To: <330248@nixpkgs.nixlore.dev>
References: <330248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330248#pullrequestreview-2202702202
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a weird one: it hasn’t seen a release in years but we just get it from the release tags of the Git repository it’s colocated in. I think we should change `version` to `"1.1.0-unstable-YYYY-MM-DD"` to reflect the actual last PyPI release version, but it’s okay to keep getting it from Git because it contains more fixes. One of those fixes is removing the `six` dependency, so let’s get rid of it here too.
