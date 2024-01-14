From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folks: Really disable tests
Date: Sun, 14 Jan 2024 15:17:32 +0000
Message-ID: <280946.c1890980404@nixpkgs.nixlore.dev>
In-Reply-To: <280946@nixpkgs.nixlore.dev>
References: <280946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280946#issuecomment-1890980404
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I wonder if we want to replace ${finalAttrs.pname} with fixed string folks here)

Okay I will do it, it is very related to this PR since `finalAttrs` is not `rec` :upside_down_face: -- https://github.com/NixOS/nixpkgs/pull/280953
