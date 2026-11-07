From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `<pkg>.overridePythonAttrs { .. }` does not support `.override`
Date: Sat, 07 Nov 2026 13:27:57 +0000
Message-ID: <370936.c6707546434@nixpkgs.nixlore.dev>
In-Reply-To: <370936@nixpkgs.nixlore.dev>
References: <370936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370936#issuecomment-6707546434
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the other hand, overridePythonAttrs exists in the returned drv of override {}

That is because `<okg>.override` is added by `callPackage` while `overridePythonAttrs` is added by `buildPythonPackage`. `claaPackage` calls the package definition, and the package definition calls `buildPythonPackage`.
