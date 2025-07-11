From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima, lima-additional-guestagents: 1.1.1 -> 1.2.0
Date: Fri, 11 Jul 2025 06:04:45 +0000
Message-ID: <423960.c3060727953@nixpkgs.nixlore.dev>
In-Reply-To: <423960@nixpkgs.nixlore.dev>
References: <423960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423960#issuecomment-3060727953
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the lima package build has started failing today on GitHub Actions runners, affecting both versions 1.1.1 and 1.2.0. This might be related to recent runner environment changes.
I've reported it to the runner-images repository: https://github.com/actions/runner-images/issues/12574

```
       > Running phase: checkPhase
       > /nix/store/rc2ghg881pd2j4np3jq8plk7vdavx1xh-stdenv-darwin/setup: line 1774: getGoDirs: command not found
       > Running phase: installPhase
       > FATA[0000] must not run as the root user
       > FATA[0000] must not run as the root user
       > FATA[0000] must not run as the root user
       > ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/08f1y9h9p91raw2q0bmvk4rfp11y2dk5-lima-1.2.0/share/bash-completion/completions/limactl.bash' does not exist or has zero size
       For full logs, run:
```
