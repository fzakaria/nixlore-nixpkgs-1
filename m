From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: add kernelModule.patches option
Date: Wed, 01 Oct 2025 11:12:59 +0000
Message-ID: <419624.c3355841956@nixpkgs.nixlore.dev>
In-Reply-To: <419624@nixpkgs.nixlore.dev>
References: <419624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419624#issuecomment-3355841956
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> as per the original PR, the point is to allow specifically patching a kernel module, therefore avoiding a full kernel rebuild, which could take as much as an hour of rebuild time.

I do understand the motivation, I just think the implications make things strictly worse and thus it's preferable to make people eat the rebuild instead.
