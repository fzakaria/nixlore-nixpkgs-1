From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflow/labels: switch to a scheduled trigger
Date: Mon, 16 Jun 2025 12:43:39 +0000
Message-ID: <416808.c2976516884@nixpkgs.nixlore.dev>
In-Reply-To: <416808@nixpkgs.nixlore.dev>
References: <416808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416808#issuecomment-2976516884
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missing comma in:

```
                    ...context.repo,
                    issue_number: pull_request.number
                    name
```

:see_no_evil:
