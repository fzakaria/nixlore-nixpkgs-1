From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.135.0 -> 1.135.3
Date: Thu, 19 Jun 2025 18:29:57 +0000
Message-ID: <418220.c2988865031@nixpkgs.nixlore.dev>
In-Reply-To: <418220@nixpkgs.nixlore.dev>
References: <418220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418220#issuecomment-2988865031
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until https://github.com/immich-app/immich/pull/19271#pullrequestreview-2943794598 is fixed the systemd service will fail with

> microservices worker error: PostgresError: permission denied to set parameter "vchordrq.prewarm_dim", stack: PostgresError: permission denied to set parameter "vchordrq.prewarm_dim"

cc @diogotcorreia
