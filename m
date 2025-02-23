From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.qcs-sdk-python: 0.21.4 -> 0.21.12
Date: Sun, 23 Feb 2025 10:17:13 +0000
Message-ID: <384412.c2676756736@nixpkgs.nixlore.dev>
In-Reply-To: <384412@nixpkgs.nixlore.dev>
References: <384412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384412#issuecomment-2676756736
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to also bump `qcs-api-client-common`:
```
Checking runtime dependencies for qcs_sdk_python-0.21.12-cp312-cp312-linux_aarch64.whl
  - qcs-api-client-common>=0.11.8 not satisfied by version 0.10.2
```
(in `qcs-sdk-python`)
