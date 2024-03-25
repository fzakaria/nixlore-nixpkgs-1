From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: osmosdr fails to build
Date: Mon, 25 Mar 2024 08:46:58 +0000
Message-ID: <298876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298876
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
fatal: unable to connect to git.osmocom.org:
git.osmocom.org[0: 2a01:4f8:120:8470::2]: errno=Connection refused
git.osmocom.org[1: 78.46.96.155]: errno=Connection refused


trying https://github.com/pothosware/SoapySDR/archive/soapy-sdr-0.8.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://github.com/EttusResearch/uhd/archive/v4.6.0.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/gwhqgjirghgvi329dv3jc772r0fqcdn7-hamlib-3.3.tar.gz.drv'...
fatal: unable to connect to git.osmocom.org:
git.osmocom.org[0: 2a01:4f8:120:8470::2]: errno=Connection refused
git.osmocom.org[1: 78.46.96.155]: errno=Connection refused

fatal: unable to connect to git.osmocom.org:
git.osmocom.org[0: 2a01:4f8:120:8470::2]: errno=Connection refused
git.osmocom.org[1: 78.46.96.155]: errno=Connection refused

  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
fatal: unable to connect to git.osmocom.org:
git.osmocom.org[0: 2a01:4f8:120:8470::2]: errno=Connection refused
git.osmocom.org[1: 78.46.96.155]: errno=Connection refused

Unable to checkout refs/tags/v0.2.4 from git://git.osmocom.org/gr-osmosdr.
error: builder for '/nix/store/w12s7k014mbp7fvxaipdd9hjqnfsfxk5-gr-osmosdr.drv' failed with exit code 1;
       last 10 log lines:
       >
       > fatal: unable to connect to git.osmocom.org:
       > git.osmocom.org[0: 2a01:4f8:120:8470::2]: errno=Connection refused
       > git.osmocom.org[1: 78.46.96.155]: errno=Connection refused
       >
       > fatal: unable to connect to git.osmocom.org:
       > git.osmocom.org[0: 2a01:4f8:120:8470::2]: errno=Connection refused
       > git.osmocom.org[1: 78.46.96.155]: errno=Connection refused
       >
       > Unable to checkout refs/tags/v0.2.4 from git://git.osmocom.org/gr-osmosdr.
       For full logs, run 'nix log /nix/store/w12s7k014mbp7fvxaipdd9hjqnfsfxk5-gr-osmosdr.drv'.
error: 1 dependencies of derivation '/nix/store/rqri507ax6kq2hiwyf5haqaabar3zw8j-gr-osmosdr-0.2.4.drv' failed to build
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-build -A gnuradioMinimal.pkgs.osmosdr (with substituter disabled)

### Additional context

nixpkgs f389216cf54c95d8071cb98a36ccf8f94485e585 release-23.11

@bjornfor

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298876
