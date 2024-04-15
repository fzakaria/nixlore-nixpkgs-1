From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: KFENCE: use-after-free read in amdgpu_bo_move+0x1ce/0x710 [amdgpu]
Date: Mon, 15 Apr 2024 04:16:21 +0000
Message-ID: <304090.c2054939133@nixpkgs.nixlore.dev>
In-Reply-To: <304090@nixpkgs.nixlore.dev>
References: <304090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304090#issuecomment-2054939133
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kreutzi could you precise your exact hardware and AMD gpu ? Have you looked at any issues upstream in https://gitlab.freedesktop.org/drm/amd/-/issues/ ?

This looks like to be a kernel bug (most likely in AMDGPU AFAIK)
