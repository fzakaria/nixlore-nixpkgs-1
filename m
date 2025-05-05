From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trl: 0.15.2 -> 0.17.0
Date: Mon, 05 May 2025 13:14:34 +0000
Message-ID: <403796.c2850972076@nixpkgs.nixlore.dev>
In-Reply-To: <403796@nixpkgs.nixlore.dev>
References: <403796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403796#issuecomment-2850972076
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version conflicts with `python312Packages.unsloth` and `python312Packages.unsloth-zoo` due to https://github.com/unslothai/unsloth/blob/main/pyproject.toml.

In a quick experiment, I could use Unsloth with version 0.17.0, but I cannot guarantee that other workloads won't fail due to the unsupported dependency.

I will keep an eye on this conflict and update `trl` as soon as `0.17.0` is compatible with Unsloth.
