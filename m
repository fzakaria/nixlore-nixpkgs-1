From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bant: 0.1.7 fix changed hash of fixed derivation.
Date: Tue, 22 Oct 2024 15:38:14 +0000
Message-ID: <350381.c2429623071@nixpkgs.nixlore.dev>
In-Reply-To: <350381@nixpkgs.nixlore.dev>
References: <350381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350381#issuecomment-2429623071
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/bazel Bazel maintainers - are there ways to get these fixed derivations more stable/auto-updated if any of the things bazel puts in the derivation ? I am not sure if this happens if bazel is updated or if a relevant other dependency, such as Java, is updated (the observed error looks like it was due to different java dependencies that were baked into the derivation somehow)
