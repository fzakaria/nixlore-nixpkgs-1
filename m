From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picosnitch: 0.14.0 -> 1.0.1
Date: Sat, 28 Oct 2023 14:58:37 +0000
Message-ID: <263034.c1783839288@nixpkgs.nixlore.dev>
In-Reply-To: <263034@nixpkgs.nixlore.dev>
References: <263034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263034#issuecomment-1783839288
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 263034` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- picosnitch
- picosnitch.dist
```
creating build/bdist.linux-x86_64/wheel/dash-2.13.0.data/data/share/jupyter/lab/extensions
error: can't copy 'dash/labextension/dist/dash-jupyterlab.tgz': doesn't exist or not a regular file
/nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 1596: pop_var_context: head of shell_variables not a function context
```
