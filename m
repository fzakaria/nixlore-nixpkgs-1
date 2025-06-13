From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/backport: cancel concurrent runs
Date: Fri, 13 Jun 2025 12:52:10 +0000
Message-ID: <414800.c2970297450@nixpkgs.nixlore.dev>
In-Reply-To: <414800@nixpkgs.nixlore.dev>
References: <414800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414800#issuecomment-2970297450
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think force-pushing would potentially result in triggering the CI on the backport PR up to 3x - and whenever someone plays with the labels after the PR had already been created.

Although that brings up an interesting aspect: If the backport label is removed, a still-open PR could also be closed automatically.
