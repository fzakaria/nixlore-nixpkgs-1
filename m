From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: configure PYTHONMALLOC when using jemalloc
Date: Tue, 31 Dec 2024 10:23:07 +0000
Message-ID: <369444.r2526351586@nixpkgs.nixlore.dev>
In-Reply-To: <369444@nixpkgs.nixlore.dev>
References: <369444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369444#pullrequestreview-2526351586
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm. matrix has been running with jemalloc for years here as well; defaulting to that should be fine.

Reviewed-by: 999eagle <999eagle@users.noreply.github.com>
