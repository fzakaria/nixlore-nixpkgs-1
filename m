From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.willow: 1.9.0 -> 1.10.0
Date: Fri, 27 Jun 2025 21:04:52 +0000
Message-ID: <404000.c3014351628@nixpkgs.nixlore.dev>
In-Reply-To: <404000@nixpkgs.nixlore.dev>
References: <404000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404000#issuecomment-3014351628
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 404000`
Commit: `b56df4f02955aeee348f4e7e95427e4debe8a886`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist
- python312Packages.wagtail-modeladmin
- python312Packages.wagtail-modeladmin.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist

  :white_check_mark: 12 packages built:

- python312Packages.wagtail
- python312Packages.wagtail-factories
- python312Packages.wagtail-factories.dist
- python312Packages.wagtail.dist
- python312Packages.willow
- python312Packages.willow.dist
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-factories.dist
- python313Packages.wagtail.dist
- python313Packages.willow
- python313Packages.willow.dist

---

Error logs: `x86_64-linux`

python312Packages.wagtail-modeladmin
<pre>unpacking source archive /nix/store/sa99gx5zj613m7rs7yifb2vszdm956ik-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/wagtail_modeladmin/wagtail_hooks.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Missing dependencies:
	Wagtail>=5.2
	Willow[heif]<2,>=1.8.0 -> pillow-heif<0.22.0,>=0.13.0</pre>
