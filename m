From: "haraldh" <haraldh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sgx-sdk: 2.21 -> 2.23
Date: Thu, 01 Feb 2024 08:37:03 +0000
Message-ID: <283405.c1920774888@nixpkgs.nixlore.dev>
In-Reply-To: <283405@nixpkgs.nixlore.dev>
References: <283405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283405#issuecomment-1920774888
X-GitHub-Login: haraldh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On a related note, I don't actually use this `sgx-ssl` package and I'm wondering how people are using this.

Currently I use `sgx-ssl` to build
https://github.com/intel/SGXDataCenterAttestationPrimitives
here: 
https://github.com/haraldh/nixsgx/tree/main/packages/sgx-dcap

As soon, as I cleaned it up, I will upstream `sgx-dcap`
