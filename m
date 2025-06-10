From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openusd: propagate dependencies OpenGL
Date: Tue, 10 Jun 2025 15:43:13 +0000
Message-ID: <414827.c2959768060@nixpkgs.nixlore.dev>
In-Reply-To: <414827@nixpkgs.nixlore.dev>
References: <414827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414827#issuecomment-2959768060
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, interesting
i was under the assumption that if you in your CMakeLists.txt find a package and link against it, cmake would automatically propagate that and ensure that any dependents would also find it to successfully link against, but it's been a while i've worked with it, so ig not

at this point, i don't have a strong preference for how it should be done, so pick whichever seems best to you!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414827`
Commit: `044563c8a994e2a2e32765caf993ee0904e317ab`

---
### `x86_64-linux`

  :white_check_mark: 19 packages built:

- blender
- blender-hip
- blendfarm
- exhibit
- f3d
- f3d.man
- f3d_egl
- f3d_egl.man
- openusd
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.f3d_egl
- python312Packages.f3d_egl.man
- python312Packages.openusd
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.f3d_egl
- python313Packages.f3d_egl.man
- python313Packages.openusd
