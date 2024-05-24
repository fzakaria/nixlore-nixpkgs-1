From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: fix build with CUDA support
Date: Fri, 24 May 2024 16:39:14 +0000
Message-ID: <314186.c2129968596@nixpkgs.nixlore.dev>
In-Reply-To: <314186@nixpkgs.nixlore.dev>
References: <314186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314186#issuecomment-2129968596
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least is not a good idea need to add CUDA to all packages that depend on opencv, no matter whether it truly needs CUDA.

This is why there currently exists the `opencv.cxxdev` output with the extra propagated-build-inputs. This should really be moved to `dev`, except that this inflates the python package's closure
