From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkpointBuildTools.prepareCheckpointBuild: stop at `installPhase`
Date: Wed, 13 Mar 2024 17:27:00 +0000
Message-ID: <295594.r1934793379@nixpkgs.nixlore.dev>
In-Reply-To: <295594@nixpkgs.nixlore.dev>
References: <295594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295594#pullrequestreview-1934793379
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like these phases were simply forgotten in the initial implementation. This looks more than sensible.
