From: "aos" <aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.anthropic: 0.46.2 -> 0.47.2
Date: Tue, 25 Feb 2025 20:29:01 +0000
Message-ID: <385086.c2683212478@nixpkgs.nixlore.dev>
In-Reply-To: <385086@nixpkgs.nixlore.dev>
References: <385086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385086#issuecomment-2683212478
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@josh Some comments:
1. I highly recommend you split up these commits into individual PRs. Start with upgrading `anthropic`, then come back to this once `anthropic` is merged.
2. You should also use our regular convention for PR titles when updating packages. Eg.
```
anthropic: 0.46.0 -> 0.47.2
```

These pointers above will make your PRs much more likely to get approved and merged.
