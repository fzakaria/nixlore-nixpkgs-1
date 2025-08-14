From: "Tiebe" <Tiebe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Thu, 14 Aug 2025 16:34:16 +0000
Message-ID: <418848.c3189097853@nixpkgs.nixlore.dev>
In-Reply-To: <418848@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#issuecomment-3189097853
X-GitHub-Login: Tiebe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, getting the following error for dart-sass when I try that

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/9k1aia8fx8vaxq7b52jj7b6iyxph96dg-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing dartConfigHook
Setting up SDK
Installing dependencies
Finished dartConfigHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing dartBuildHook
/nix/store/52ncd64ajv2q1mbyp9975d3xhxmnan6r-python3.13-yq-3.4.3-aarch64-unknown-linux-gnu/bin/.yq-wrapped: /nix/store/52ncd64ajv2q1mbyp9975d3xhxmnan6r-python3.13-yq-3.4.3-aarch64-unknown-linux-gnu/bin/yq: line 3: syntax error near unexpected token `lambda'
/nix/store/52ncd64ajv2q1mbyp9975d3xhxmnan6r-python3.13-yq-3.4.3-aarch64-unknown-linux-gnu/bin/.yq-wrapped: /nix/store/52ncd64ajv2q1mbyp9975d3xhxmnan6r-python3.13-yq-3.4.3-aarch64-unknown-linux-gnu/bin/yq: line 3: `import sys;import site;import functools;sys.argv[0] = '/nix/store/52ncd64ajv2q1mbyp9975d3xhxmnan6r-python3.13-yq-3.4.3-aarch64-unknown-linux-gnu/bin/yq';functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/52ncd64ajv2q1mbyp9975d3xhxmnan6r-python3.13-yq-3.4.3-aarch64-unknown-linux-gnu/lib/python3.13/site-packages','/nix/store/55b76qmi451kl53c33rkd656a0qyxs0i-python3.13-argcomplete-3.6.2-aarch64-unknown-linux-gnu/lib/python3.13/site-packages','/nix/store/1rnnxh6j9qa19hj67z60bbsw2ik1f6yg-python3.13-pyyaml-6.0.2-aarch64-unknown-linux-gnu/lib/python3.13/site-packages','/nix/store/lbqgxls498j98582lqf75fkjb49parc9-python3.13-tomlkit-0.13.3-aarch64-unknown-linux-gnu/lib/python3.13/site-packages','/nix/store/5vnjvslz5ccp1mvy6p847mhgq8zvccdh-python3.13-xmltodict-0.14.2-aarch64-unknown-linux-gnu/lib/python3.13/site-packages'], site._init_pathinfo());'
Finished dartBuildHook
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing dartInstallHook
/nix/store/52ncd64ajv2q1mbyp9975d3xhxmnan6r-python3.13-yq-3.4.3-aarch64-unknown-linux-gnu/bin/.yq-wrapped: /nix/store/52ncd64ajv2q1mbyp9975d3xhxmnan6r-python3.13-yq-3.4.3-aarch64-unknown-linux-gnu/bin/yq: line 3: syntax error near unexpected token `lambda'
/nix/store/52ncd64ajv2q1mbyp9975d3xhxmnan6r-python3.13-yq-3.4.3-aarch64-unknown-linux-gnu/bin/.yq-wrapped: /nix/store/52ncd64ajv2q1mbyp9975d3xhxmnan6r-python3.13-yq-3.4.3-aarch64-unknown-linux-gnu/bin/yq: line 3: `import sys;import site;import functools;sys.argv[0] = '/nix/store/52ncd64ajv2q1mbyp9975d3xhxmnan6r-python3.13-yq-3.4.3-aarch64-unknown-linux-gnu/bin/yq';functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/52ncd64ajv2q1mbyp9975d3xhxmnan6r-python3.13-yq-3.4.3-aarch64-unknown-linux-gnu/lib/python3.13/site-packages','/nix/store/55b76qmi451kl53c33rkd656a0qyxs0i-python3.13-argcomplete-3.6.2-aarch64-unknown-linux-gnu/lib/python3.13/site-packages','/nix/store/1rnnxh6j9qa19hj67z60bbsw2ik1f6yg-python3.13-pyyaml-6.0.2-aarch64-unknown-linux-gnu/lib/python3.13/site-packages','/nix/store/lbqgxls498j98582lqf75fkjb49parc9-python3.13-tomlkit-0.13.3-aarch64-unknown-linux-gnu/lib/python3.13/site-packages','/nix/store/5vnjvslz5ccp1mvy6p847mhgq8zvccdh-python3.13-xmltodict-0.14.2-aarch64-unknown-linux-gnu/lib/python3.13/site-packages'], site._init_pathinfo());'
ln: failed to create symbolic link '/nix/store/9k0vnksap1alxfk81w1x31hpmzgi8nfb-dart-sass-aarch64-unknown-linux-gnu-1.89.2/bin/dart-sass': No such file or directory
```
