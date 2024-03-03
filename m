From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: 8.0 -> 8.2
Date: Sun, 03 Mar 2024 20:12:36 +0000
Message-ID: <293073.r1913106815@nixpkgs.nixlore.dev>
In-Reply-To: <293073@nixpkgs.nixlore.dev>
References: <293073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293073#pullrequestreview-1913106815
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

we should probably add this as well to prevent issues with prism reporting a version differing from what we've set in the expression again

```nix
{
  passthru.tests.version = testers.testVersion {
    package = prismlauncher-unwrapped;
  };
}
```
