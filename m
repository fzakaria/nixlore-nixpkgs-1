From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thin-provisioning-tools: fix cross compilation
Date: Wed, 16 Jul 2025 01:43:32 +0000
Message-ID: <424930.c3076447130@nixpkgs.nixlore.dev>
In-Reply-To: <424930@nixpkgs.nixlore.dev>
References: <424930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424930#issuecomment-3076447130
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for this!
> 
> This builds for me. Unfortunately I can't really test the cross-built product or say much beyond it compiling.
> 
> (edit: to clarify, this builds `x86_64-linux` natively, and cross `aarch64-linux` on an `x86_64-linux` host.)

Yeah, there should be a less janky solution once this PR is merged / rebased, so blocked on that: #196333
