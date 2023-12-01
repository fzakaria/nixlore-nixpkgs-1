From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passwdqc: init at 2.0.3
Date: Fri, 01 Dec 2023 12:25:41 +0000
Message-ID: <271271.c1836036814@nixpkgs.nixlore.dev>
In-Reply-To: <271271@nixpkgs.nixlore.dev>
References: <271271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271271#issuecomment-1836036814
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 271271` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- passwdqc
- passwdqc.man
```
error: builder for '/nix/store/a93d6ijc9gn1h3mhjqam5i1cdrshzpqd-passwdqc-2.0.3.drv' failed with exit code 2;
       last 10 log lines:
       >             CYGWIN=true \
       >             all_wrapped;; \
       > *)      make all_wrapped;; \
       > esac
       > make[1]: Entering directory '/private/tmp/nix-build-passwdqc-2.0.3.drv-0/source'
       > gcc  -DPACKAGE=\\\"passwdqc\\\" -Wall -W -O2 -fPIC -c pam_passwdqc.c
       > /nix/store/x1xxsh1gp6y389hyl40a0i74dkxiprl7-bash-5.2-p15/bin/bash: line 1: gcc: command not found
       > make[1]: *** [Makefile:203: pam_passwdqc.o] Error 127
       > make[1]: Leaving directory '/private/tmp/nix-build-passwdqc-2.0.3.drv-0/source'
       > make: *** [Makefile:129: all] Error 2
       For full logs, run 'nix log /nix/store/a93d6ijc9gn1h3mhjqam5i1cdrshzpqd-passwdqc-2.0.3.drv'.
error: 1 dependencies of derivation '/nix/store/cw554rj02bshgr55ydik9hnlh892hckr-review-shell.drv' failed to build
```
