From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Mon, 16 Jun 2025 13:58:41 +0000
Message-ID: <416808.c2976774804@nixpkgs.nixlore.dev>
In-Reply-To: <416808@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#issuecomment-2976774804
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes - we use that already. I just copied the hardcoded `comparison/` value from the `actions/download-artifact` action that we had set up previously and somehow... this didn't fail in my fork, even though it ran with multiple PRs. I think it had only one artifact to download, the other one was expired and the remaining two PRs didn't have any or so :)
