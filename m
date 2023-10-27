From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail2ban error "name 'null' is not defined"
Date: Fri, 27 Oct 2023 17:29:47 +0000
Message-ID: <263433.c1783269481@nixpkgs.nixlore.dev>
In-Reply-To: <263433@nixpkgs.nixlore.dev>
References: <263433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263433#issuecomment-1783269481
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Waiting to test... As, I ran rebuild switch trying to move to the new unstable nixpkgs (```NixOS 23.11.20231024.8efd5d1```) and was thrown a new error. Thus, preventing me from getting to see the fix.
```
building the system configuration...
error: builder for '/nix/store/4mjb9vlmlmnwwizka25pp9klak2b7zyg-python3.11-flask-mongoengine-1.0.0.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
       >   File "<frozen importlib._bootstrap_external>", line 940, in exec_module
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "/nix/store/cx9si6j72vppyj93lmgqmbxai0s7kzac-python3.11-flask-mongoengine-1.0.0/lib/python3.11/site-packages/flask_mongoengine/__init__.py", line 10, in <module>
       >     from .json import override_json_encoder
       >   File "/nix/store/cx9si6j72vppyj93lmgqmbxai0s7kzac-python3.11-flask-mongoengine-1.0.0/lib/python3.11/site-packages/flask_mongoengine/json.py", line 2, in <module>
       >     from flask.json import JSONEncoder
       > ImportError: cannot import name 'JSONEncoder' from 'flask.json' (/nix/store/z3xw0zpb1d7kaaxl27fljv878k3yckvs-python3.11-flask-2.3.3/lib/python3.11/site-packages/flask/json/__init__.py)
       For full logs, run 'nix log /nix/store/4mjb9vlmlmnwwizka25pp9klak2b7zyg-python3.11-flask-mongoengine-1.0.0.drv'.
error: 1 dependencies of derivation '/nix/store/xnq0dk6zpxwi4zh5jqvak305qk0515s4-python3.11-flask-security-too-5.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gxvzg3zcdriqzmbs731a337jg4mb5vv8-pgadmin-7.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9lya2rjrmv0awfhvv19b938xiazzvbnf-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4mqgjs2jm79f2a636zin6xh60vbdr7y9-pgadmin-7.7_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3dgps89vdi3n66lyri5vhj9lxnmg00p3-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mz1i08f2mh53vw5bf4inl181dzcy7x6v-nixos-system-nixos-23.11.20231024.8efd5d1.drv' failed to build
```
