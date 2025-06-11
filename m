From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amnezia-vpn: add support for Amnezia Premium official servers
Date: Wed, 11 Jun 2025 23:07:33 +0000
Message-ID: <405618.c2964507144@nixpkgs.nixlore.dev>
In-Reply-To: <405618@nixpkgs.nixlore.dev>
References: <405618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405618#issuecomment-2964507144
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 405618`
Commit: `76e0538fcd79feb3fade4a4abe66a1c74e4c2afa`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amnezia-vpn

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amnezia-vpn

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- amnezia-vpn

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- amnezia-vpn

---

Error logs: `x86_64-darwin`

amnezia-vpn
<pre>ld: warning: object file (/tmp/nix-build-amnezia-vpn-4.8.6.0.drv-0/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-der_ecx_key.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/tmp/nix-build-amnezia-vpn-4.8.6.0.drv-0/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-der_rsa_gen.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/tmp/nix-build-amnezia-vpn-4.8.6.0.drv-0/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-der_rsa_key.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/tmp/nix-build-amnezia-vpn-4.8.6.0.drv-0/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-der_wrap_gen.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/tmp/nix-build-amnezia-vpn-4.8.6.0.drv-0/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-provider_ctx.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/tmp/nix-build-amnezia-vpn-4.8.6.0.drv-0/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-provider_err.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/tmp/nix-build-amnezia-vpn-4.8.6.0.drv-0/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-ciphercommon.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/tmp/nix-build-amnezia-vpn-4.8.6.0.drv-0/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-ciphercommon_block.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/tmp/nix-build-amnezia-vpn-4.8.6.0.drv-0/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-ciphercommon_ccm.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/tmp/nix-build-amnezia-vpn-4.8.6.0.drv-0/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-ciphercommon_ccm_hw.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/tmp/nix-build-amnezia-vpn-4.8.6.0.drv-0/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-ciphercommon_gcm.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/tmp/nix-build-amnezia-vpn-4.8.6.0.drv-0/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-ciphercommon_gcm_hw.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/tmp/nix-build-amnezia-vpn-4.8.6.0.drv-0/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-ciphercommon_hw.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/tmp/nix-build-amnezia-vpn-4.8.6.0.drv-0/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-digestcommon.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
ld: warning: object file (/tmp/nix-build-amnezia-vpn-4.8.6.0.drv-0/source/client/cmake/../3rd-prebuilt/3rd-prebuilt/openssl//macos/lib/libcrypto.a(libcommon-lib-tls_pad.o)) was built for newer macOS version (12.7.4) than being linked (10.15)
[100%] Built target AmneziaVPN
buildPhase completed in 3 minutes 58 seconds
Running phase: glibPreInstallPhase
Running phase: installPhase
install: cannot stat 'client/AmneziaVPN': No such file or directory</pre>

---

Error logs: `aarch64-darwin`

amnezia-vpn
<pre>      bool QFutureInterface<amnezia::error_code_ns::ErrorCode>::reportAndEmplaceResult<amnezia::error_code_ns::ErrorCode, true>(int, amnezia::error_code_ns::ErrorCode&&) in installController.cpp.o
  "QtPrivate::ResultStoreBase::containsValidResultItem(int) const", referenced from:
      bool QFutureInterface<amnezia::error_code_ns::ErrorCode>::reportAndEmplaceResult<amnezia::error_code_ns::ErrorCode, true>(int, amnezia::error_code_ns::ErrorCode&&) in serverController.cpp.o
      bool QFutureInterface<int>::reportAndEmplaceResult<int, true>(int, int&&) in sshclient.cpp.o
      bool QFutureInterface<amnezia::error_code_ns::ErrorCode>::reportAndEmplaceResult<amnezia::error_code_ns::ErrorCode, true>(int, amnezia::error_code_ns::ErrorCode&&) in sshclient.cpp.o
      bool QFutureInterface<amnezia::error_code_ns::ErrorCode>::reportAndEmplaceResult<amnezia::error_code_ns::ErrorCode, true>(int, amnezia::error_code_ns::ErrorCode&&) in installController.cpp.o
  "QtPrivate::ResultStoreBase::count() const", referenced from:
      bool QFutureInterface<amnezia::error_code_ns::ErrorCode>::reportAndEmplaceResult<amnezia::error_code_ns::ErrorCode, true>(int, amnezia::error_code_ns::ErrorCode&&) in serverController.cpp.o
      bool QFutureInterface<int>::reportAndEmplaceResult<int, true>(int, int&&) in sshclient.cpp.o
      bool QFutureInterface<amnezia::error_code_ns::ErrorCode>::reportAndEmplaceResult<amnezia::error_code_ns::ErrorCode, true>(int, amnezia::error_code_ns::ErrorCode&&) in sshclient.cpp.o
      bool QFutureInterface<amnezia::error_code_ns::ErrorCode>::reportAndEmplaceResult<amnezia::error_code_ns::ErrorCode, true>(int, amnezia::error_code_ns::ErrorCode&&) in installController.cpp.o
  "QtPrivate::ResultStoreBase::resultAt(int) const", referenced from:
      ServerController::isServerDpkgBusy(amnezia::ServerCredentials const&, amnezia::ContainerEnumNS::DockerContainer) in serverController.cpp.o
      int QFutureWatcher<int>::result<int, void>() const in sshclient.cpp.o
      amnezia::error_code_ns::ErrorCode QFutureWatcher<amnezia::error_code_ns::ErrorCode>::result<amnezia::error_code_ns::ErrorCode, void>() const in sshclient.cpp.o
      amnezia::error_code_ns::ErrorCode QFutureWatcher<amnezia::error_code_ns::ErrorCode>::result<amnezia::error_code_ns::ErrorCode, void>() const in installController.cpp.o
  "QByteArray::mid(long long, long long) const &", referenced from:
      qrCodeUtils::generateQrCodeImageSeries(QByteArray const&) in qrCodeUtils.cpp.o
      GatewayController::getProxyUrls() in gatewayController.cpp.o
      OpenVpnProtocol::onReadyReadDataFromManagementServer(</pre>

Seems to match hydra

https://hydra.nixos.org/build/299323918
https://hydra.nixos.org/build/299323914
