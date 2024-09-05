From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantalaimon: fix startup
Date: Thu, 05 Sep 2024 00:16:52 +0000
Message-ID: <339611.c2330361271@nixpkgs.nixlore.dev>
In-Reply-To: <339611@nixpkgs.nixlore.dev>
References: <339611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339611#issuecomment-2330361271
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libolm dependency is upstream (matrix-nio), not pantalaimon. It feels wrong to fault pantalaimon for this.
