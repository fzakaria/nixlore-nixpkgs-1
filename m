From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.torchmetrics: 1.4.3 -> 1.6.1
Date: Wed, 23 Oct 2024 07:42:25 +0000
Message-ID: <350488.c2431169875@nixpkgs.nixlore.dev>
In-Reply-To: <350488@nixpkgs.nixlore.dev>
References: <350488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350488#issuecomment-2431169875
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64 failure is new https://hydra.nixos.org/build/276257303

Indeed :'(
I have no idea why though:
```
terminate called after throwing an instance of 'onnxruntime::OnnxRuntimeException'
  what():  /build/source/include/onnxruntime/core/common/logging/logging.h:320 static const onnxruntime::logging::Logger& onnxruntime::logging::LoggingManager::DefaultLogger() Attempt to use DefaultLogger but none has been registered.
```
