From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump fprintd-tod and libfprintd-tod
Date: Thu, 18 Jul 2024 11:15:44 +0000
Message-ID: <328139.c2236247227@nixpkgs.nixlore.dev>
In-Reply-To: <328139@nixpkgs.nixlore.dev>
References: <328139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328139#issuecomment-2236247227
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/sjglvj446k3r0fbasg1b2wrazyamw0vh-libfprint-2-tod1-vfs0090-0.8.5.drv' failed with exit code 1;
       last 10 log lines:
       >   394 | gboolean     fp_device_supports_capture (FpDevice *device);
       >       |              ^~~~~~~~~~~~~~~~~~~~~~~~~~
       > ../vfs0090.c: In function 'reactivate_ssm':
       > ../vfs0090.c:2955:7: error: too many arguments to function 'fpi_ssm_next_state_delayed'
       >  2955 |       fpi_ssm_next_state_delayed (ssm, 100, NULL);
       >       |       ^~~~~~~~~~~~~~~~~~~~~~~~~~
       > /nix/store/cxad2pzz0dfj3dpwppy96j0jsnsn7pwy-libfprint-tod-1.94.7+tod1/include/libfprint-2/tod-1/fpi-ssm.h:79:6: note: declared here
       >    79 | void fpi_ssm_next_state_delayed (FpiSsm *machine,
       >       |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/sjglvj446k3r0fbasg1b2wrazyamw0vh-libfprint-2-tod1-vfs0090-0.8.5.drv'.
error: 1 dependencies of derivation '/nix/store/81cxy6v9aqrbkabn3p3vcx3n5pqq8nnh-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/328139

1 package failed to build:
libfprint-2-tod1-vfs0090

7 packages built:
fprintd-tod fprintd-tod.devdoc libfprint-2-tod1-elan libfprint-2-tod1-goodix libfprint-2-tod1-goodix-550a libfprint-tod libfprint-tod.devdoc
```

:thinking: 

Edit: this should have been fixed by the latest commit
