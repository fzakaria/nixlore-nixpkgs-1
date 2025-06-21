From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.135.0 -> 1.135.3
Date: Sat, 21 Jun 2025 03:35:19 +0000
Message-ID: <418220.c2993292450@nixpkgs.nixlore.dev>
In-Reply-To: <418220@nixpkgs.nixlore.dev>
References: <418220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418220#issuecomment-2993292450
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Until [immich-app/immich#19271 (review)](https://github.com/immich-app/immich/pull/19271#pullrequestreview-2943794598) is fixed the systemd service will fail with
> > > microservices worker error: PostgresError: permission denied to set parameter "vchordrq.prewarm_dim", stack: PostgresError: permission denied to set parameter "vchordrq.prewarm_dim"
> > 
> > 
> > cc @diogotcorreia
> 
> You merged this, but from the linked conversation I cannot understand if this was resolved now or not. If I apply this PR to my system now, will my immich installation still start, or will it fail with the mention error?

It was resolved by https://github.com/immich-app/immich/pull/19363.
