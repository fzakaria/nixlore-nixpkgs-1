From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: fix sip and pyqt5-sip compatibility
Date: Mon, 18 Dec 2023 17:14:42 +0000
Message-ID: <274408.c1861097906@nixpkgs.nixlore.dev>
In-Reply-To: <274408@nixpkgs.nixlore.dev>
References: <274408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274408#issuecomment-1861097906
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usage of `pyqt5_sip` version `12.13.0` is causing many warnings:

```
 WARNING    warning:/nix/store/jqr1f2a4d4ihmzjyf8vr9319s0nq7whf-qgis-unwrapped-3.34.1/share/qgis/python/plugins/processing/core/ProcessingConfig.py:37: DeprecationWarning: sipPyTypeDict() is deprecated, the extension module should use sipPyTypeDictRef() instead
```

Downgrade to `12.12.1` if fixing this problem.
