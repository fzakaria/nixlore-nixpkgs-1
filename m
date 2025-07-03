From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/labels: manage "needs: reviewer" label
Date: Thu, 03 Jul 2025 16:11:44 +0000
Message-ID: <422069.c3032830877@nixpkgs.nixlore.dev>
In-Reply-To: <422069@nixpkgs.nixlore.dev>
References: <422069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422069#issuecomment-3032830877
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the condition to include `!pull_request.draft`.. because many draft PRs don't have reviewers, yet, but should also not be labelled that way.
