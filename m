From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: Fix cross compilation
Date: Wed, 05 Feb 2025 18:41:55 +0000
Message-ID: <378297.r2596673525@nixpkgs.nixlore.dev>
In-Reply-To: <378297@nixpkgs.nixlore.dev>
References: <378297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378297#pullrequestreview-2596673525
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add `strictDeps = true;` to prevent cross from regressing.
