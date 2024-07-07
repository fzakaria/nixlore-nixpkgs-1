From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] portfolio: 0.69.0 -> 0.69.1
Date: Sun, 07 Jul 2024 19:46:48 +0000
Message-ID: <325330.r2161913671@nixpkgs.nixlore.dev>
In-Reply-To: <325330@nixpkgs.nixlore.dev>
References: <325330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325330#pullrequestreview-2161913671
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The package update looks good to me, and `portfolio` runs smoothly. While you were cleaning up the package, we could also drop the custom update script and replace it with something like this:

```nix
passthru.updateScript = gitUpdater {
  url = "https://github.com/buchen/portfolio.git";
};
```

Reviewed-by: kilianar <kilianar@users.noreply.github.com>
