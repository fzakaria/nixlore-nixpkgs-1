From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amdgpu: init module
Date: Sun, 16 Jun 2024 21:12:19 +0000
Message-ID: <319865.c2171884834@nixpkgs.nixlore.dev>
In-Reply-To: <319865@nixpkgs.nixlore.dev>
References: <319865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319865#issuecomment-2171884834
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, but is there a reason `amdgpu` x driver is still available on nixpkgs? Shouldn't we deprecate and eventually remove it?

modesetting does not yet support some AMD-specific things such as TearFree IIRC.

I agree that it should be used by default though, even on AMDGPUs.
