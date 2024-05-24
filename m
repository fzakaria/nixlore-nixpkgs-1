From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: fix build with CUDA support
Date: Fri, 24 May 2024 15:33:07 +0000
Message-ID: <314186.c2129833949@nixpkgs.nixlore.dev>
In-Reply-To: <314186@nixpkgs.nixlore.dev>
References: <314186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314186#issuecomment-2129833949
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds, and loads e.g. libcudart at startup, but how do I test any actual cuda-dependent functionality?
