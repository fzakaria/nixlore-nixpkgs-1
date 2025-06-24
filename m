From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 14:03:52 +0000
Message-ID: <419481.c3000644773@nixpkgs.nixlore.dev>
In-Reply-To: <419481@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#issuecomment-3000644773
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Inspecting locally
> 
> ```shell
> gh api /repos/NixOS/nixpkgs/issues/238561/timeline
> ```

Aha!

I was looking at `/repos/NixOS/nixpkgs/issues/238561/events` and didn't see anything that didn't have `created_at`. That explains it, then :)
