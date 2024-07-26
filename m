From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice-365: init at 12.8.2.17001
Date: Fri, 26 Jul 2024 01:39:13 +0000
Message-ID: <329296.r2200729741@nixpkgs.nixlore.dev>
In-Reply-To: <329296@nixpkgs.nixlore.dev>
References: <329296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329296#pullrequestreview-2200729741
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
 /nix/store/dlh32zrx7nf212jzz5a4vqarwmfgzgq0-wpsoffice-365-12.8.2.17001/opt/kingsoft/wps-office/office6/librpcwppapi.so       > warn: auto-patchelf ignoring missing libQtXml.so.4 wanted by /nix/store/dlh32zrx7nf212jzz5a4vqarwmfgzgq0-wpsoffice-365-12.8.2.17001/opt/kingsoft/wps-office/office6/librpcwppapi.so       > warn: auto-patchelf ignoring missing libQtNetwork.so.4 wanted by /nix/store/dlh32zrx7nf212jzz5a4vqarwmfgzgq0-wpsoffice-365-12.8.2.17001/opt/kingsoft/wps-office/office6/librpcwpsapi.so
       > warn: auto-patchelf ignoring missing libQtXml.so.4 wanted by /nix/store/dlh32zrx7nf212jzz5a4vqarwmfgzgq0-wpsoffice-365-12.8.2.17001/opt/kingsoft/wps-office/office6/librpcwpsapi.so
       > warn: auto-patchelf ignoring missing libQtNetwork.so.4 wanted by /nix/store/dlh32zrx7nf212jzz5a4vqarwmfgzgq0-wpsoffice-365-12.8.2.17001/opt/kingsoft/wps-office/office6/librpcetapi.so
       > warn: auto-patchelf ignoring missing libQtXml.so.4 wanted by /nix/store/dlh32zrx7nf212jzz5a4vqarwmfgzgq0-wpsoffice-365-12.8.2.17001/opt/kingsoft/wps-office/office6/librpcetapi.so
       > warn: auto-patchelf ignoring missing libnautilus-extension.so.1 wanted by /nix/store/dlh32zrx7nf212jzz5a4vqarwmfgzgq0-wpsoffice-365-12.8.2.17001/opt/kingsoft/wps-office/office6/libwps-nautilusmbset.so
       > warn: auto-patchelf ignoring missing libcaja-extension.so.1 wanted by /nix/store/dlh32zrx7nf212jzz5a4vqarwmfgzgq0-wpsoffice-365-12.8.2.17001/opt/kingsoft/wps-office/office6/libwps-cajambset.so
       > warn: auto-patchelf ignoring missing libcaja-extension.so.1 wanted by /nix/store/dlh32zrx7nf212jzz5a4vqarwmfgzgq0-wpsoffice-365-12.8.2.17001/opt/kingsoft/wps-office/office6/libwps-print.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run 'nix-store -l /nix/store/pr2dxlrrmf1vmb994zmpd15lf7qwyas5-wpsoffice-365-12.8.2.17001.drv'.
error: 1 dependencies of derivation '/nix/store/gw4nx3i6l60gx3c09hi7zsqa55hxd8fh-review-shell.drv' failed to build
```

Not sure why autoPatchelfIgnoreMissingDeps is not working
