From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: add "has: port to stable" label on success
Date: Sun, 04 May 2025 17:15:56 +0000
Message-ID: <404142.c2849321921@nixpkgs.nixlore.dev>
In-Reply-To: <404142@nixpkgs.nixlore.dev>
References: <404142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404142#issuecomment-2849321921
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, it seems the step does not report its success or failure correctly, meaning this doesn't work properly.
> 
> See for example #368478

gnah, that's unexpected. Maybe the [`created_pull_requests` output ](https://github.com/korthout/backport-action?tab=readme-ov-file#outputs) works better, because... how could that be wrong if no PR was created?
