From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "workflows: add concurrency group to check-by-name workflow"
Date: Wed, 24 Apr 2024 02:43:44 +0000
Message-ID: <306430.c2073897166@nixpkgs.nixlore.dev>
In-Reply-To: <306430@nixpkgs.nixlore.dev>
References: <306430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306430#issuecomment-2073897166
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [Ahh](https://github.com/NixOS/nixpkgs/actions/runs/8808862830):
> 
> > Canceling since a higher priority waiting request for 'check-by-name-refs/heads/master' exists
> 
> I guess we should use `${{ github.event.pull_request.number }}` instead.

Ah that makes sense!
