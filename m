From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-run: Add libsecret for bitwarden
Date: Wed, 25 Sep 2024 17:40:07 +0000
Message-ID: <343845.c2374752975@nixpkgs.nixlore.dev>
In-Reply-To: <343845@nixpkgs.nixlore.dev>
References: <343845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343845#issuecomment-2374752975
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
evaluating derivation 'path:/etc/nixos/.config/home-manager#homeConfigurations."adminy".activationPacerror: builder for '/nix/store/f429rwc897phs97f27f0w0gkrv74103r-libsecret-0.21.4.drv' failed with exit code 1;
       last 10 log lines:
       > 20/24 libsecret:libsecret / test-collection       FAIL            3.96s   killed by signal 5 SIGTRAP
       >
       > Ok:                 23
       > Expected Fail:      0
       > Fail:               1
       > Unexpected Pass:    0
       > Skipped:            0
       > Timeout:            0
       >
       > Full log written to /build/libsecret-0.21.4/build/meson-logs/testlog.txt
       For full logs, run 'nix log /nix/store/f429rwc897phs97f27f0w0gkrv74103r-libsecret-0.21.4.drv'.
error: 1 dependencies of derivation '/nix/store/prw4lp7q7djig3n8383ynqd4527f94la-appimage-run-usr-multi.drv' failed to build
error: 1 dependencies of derivation '/nix/store/spi5fdbybp9lsbwqql6pfy8wll8jv8md-appimage-run-fhs.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cwy8vd8dm59mk336kzz8bfbnvn35nvj2-appimage-run-init.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9r93ys2rhya1yn6zskl6y6cqcx1vpd6b-appimage-run.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b1hh6z7k6hm0q0cv6x256373dsfpbf39-davinci-resolve-19.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wf8fka6ff0l0vbk6fardaiyvnj5rhx5h-davinci-resolve-19.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a1dw2x2dgd9igdsfzv9y7q3m0jks0px9-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qsbgwnqafmnny3lbzlpgq3kvm5i1n5dl-home-manager-generation.drv' failed to build
```
