From: "angela-dang-src" <angela-dang-src@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia.withPackages: fix for overrides not in a registry
Date: Tue, 02 Jul 2024 22:17:57 +0000
Message-ID: <324004.c2204550406@nixpkgs.nixlore.dev>
In-Reply-To: <324004@nixpkgs.nixlore.dev>
References: <324004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324004#issuecomment-2204550406
X-GitHub-Login: angela-dang-src
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wondering whether `julia.withPackages` is broken right now for some basic packages?

A simple environment such as `nix-shell -p 'julia.withPackages [ "Distributions" ]'` fails to build on 24.05 and unstable.

Other environments do build, e.g. `[ "DataFrames" ]`.
