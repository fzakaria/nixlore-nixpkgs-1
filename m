From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcachegrind: fix graphviz missing at runtime
Date: Sat, 22 Jun 2024 12:42:05 +0000
Message-ID: <321756.r2133800817@nixpkgs.nixlore.dev>
In-Reply-To: <321756@nixpkgs.nixlore.dev>
References: <321756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321756#pullrequestreview-2133800817
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Should use `makeWrapperArgs` to avoid double wrapping.
