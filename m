From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: 0.7.4 -> 0.7.5
Date: Sat, 15 Feb 2025 13:09:04 +0000
Message-ID: <382251.r2619407128@nixpkgs.nixlore.dev>
In-Reply-To: <382251@nixpkgs.nixlore.dev>
References: <382251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382251#pullrequestreview-2619407128
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It failed to build on my aarch64-darwin environment.
```
❯ nix-store -l /nix/store/0ji927vdxz9y89pc76wr4sf0z30rs558-clash-rs-0.7.5-vendor-staging.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/7c4y7d5gqvh9x93w0dsw56dzicy7xq8q-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Traceback (most recent call last):
  File "/nix/store/1kjmldad7i8dq70hbv46fdb12qdm4ipp-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 15, in <module>
    import requests
  File "/nix/store/p690r5cdk99ic6fn39g1fmqw4sg5ikfc-python3-3.12.8-env/lib/python3.12/site-packages/requests/__init__.py", line 164, in <module>
    from .api import delete, get, head, options, patch, post, put, request
  File "/nix/store/p690r5cdk99ic6fn39g1fmqw4sg5ikfc-python3-3.12.8-env/lib/python3.12/site-packages/requests/api.py", line 11, in <module>
    from . import sessions
  File "/nix/store/p690r5cdk99ic6fn39g1fmqw4sg5ikfc-python3-3.12.8-env/lib/python3.12/site-packages/requests/sessions.py", line 15, in <module>
    from .adapters import HTTPAdapter
  File "/nix/store/p690r5cdk99ic6fn39g1fmqw4sg5ikfc-python3-3.12.8-env/lib/python3.12/site-packages/requests/adapters.py", line 81, in <module>
    _preloaded_ssl_context.load_verify_locations(
PermissionError: [Errno 1] Operation not permitted
```
