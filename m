From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib/meta: add platform constraints algebra
Date: Wed, 26 Aug 2026 21:59:32 +0000
Message-ID: <348238.c5431610406@nixpkgs.nixlore.dev>
In-Reply-To: <348238@nixpkgs.nixlore.dev>
References: <348238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348238#issuecomment-5431610406
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They also suggested that we could just make the `constraints` a package input injected via callPackage. That way, you could just create your scope to make the set contain cached values for fast-pathing the platform check and we remove one (potentially quite perf costly) function invocation.
