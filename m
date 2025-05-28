From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lauti: rename from eintopf and update to 1.0.0
Date: Wed, 28 May 2025 17:45:28 +0000
Message-ID: <403263.c2917134687@nixpkgs.nixlore.dev>
In-Reply-To: <403263@nixpkgs.nixlore.dev>
References: <403263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403263#issuecomment-2917134687
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says a19c7490faa5bdf0763409926261b93a5194f348 `lauti: rename from eintopf and update to 1.0.0` broke tests eval for a few packages due to a missing test rename. Proposed a test rename as:
- https://github.com/NixOS/nixpkgs/pull/411823
