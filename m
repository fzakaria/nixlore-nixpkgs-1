From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] init kuyen-icon-theme, and antu-icon-theme
Date: Fri, 02 Feb 2024 01:11:46 +0000
Message-ID: <280874.c1922606448@nixpkgs.nixlore.dev>
In-Reply-To: <280874@nixpkgs.nixlore.dev>
References: <280874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280874#issuecomment-1922606448
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you squash the changes into 3 commits like this?

```
maintainers: add iamanaws
kuyen-icon-theme: init at 0-unstable-2024-01-27
antu-icon-theme: init at 0-unstable-2024-01-23
```

If you're unfamiliar with interactive rebasing, feel free to ask. It might be a good idea to mark the PR as draft before force pushing. If you accidentally include a bunch of other commits in the rebase, it will ping a ton of people unless it's marked as draft.
