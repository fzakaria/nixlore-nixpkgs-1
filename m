From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.haskore: fixed broken package (doJailbreak, dontCheck)
Date: Wed, 25 Jun 2025 13:48:34 +0000
Message-ID: <419877.c3004852642@nixpkgs.nixlore.dev>
In-Reply-To: <419877@nixpkgs.nixlore.dev>
References: <419877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419877#issuecomment-3004852642
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I supposed to fix my mistakes and create a new pull request or is there a possibility to 'add' to this one?

Keep this pull request. You will now have to `git rebase` your branch and make the changes accordingly. Since you only have a single commit, you can just make the changes and then `git commit --amend` them to the existing commit. Then you'll need to force push the existing branch.
