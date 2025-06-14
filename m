From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql.withPackages.pg_config: fix paths
Date: Sat, 14 Jun 2025 09:26:44 +0000
Message-ID: <407920.c2972549653@nixpkgs.nixlore.dev>
In-Reply-To: <407920@nixpkgs.nixlore.dev>
References: <407920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407920#issuecomment-2972549653
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds look fine, so far, but we are back to omnigres failing on darwin as mentioned in https://github.com/NixOS/nixpkgs/pull/407920#issuecomment-2953798623. I thought I had fixed it temporarily, but that wasn't the case because my "propagate dev output" change essentially just reverted everything I did previously.

So still need to investigate why omnigres can suddenly not find symbols on darwin.
