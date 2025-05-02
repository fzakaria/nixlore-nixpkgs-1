From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.trl: 0.15.2 -> 0.17.0
Date: Fri, 02 May 2025 15:42:20 +0000
Message-ID: <403613.c2847538649@nixpkgs.nixlore.dev>
In-Reply-To: <403613@nixpkgs.nixlore.dev>
References: <403613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403613#issuecomment-2847538649
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version conflicts with `python312Packages.unsloth` and `python312Packages.unsloth-zoo` due to https://github.com/unslothai/unsloth/blob/main/pyproject.toml.

In a quick experiment, I could use Unsloth with version 0.17.0, but I cannot guarantee that other workloads won't fail due to the unsupported dependency.

I will keep an eye on this conflict and update `trl` as soon as `0.17.0` is compatible with Unsloth.
