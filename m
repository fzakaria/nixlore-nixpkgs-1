From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-psw+aesmd: 2.24 -> 2.25
Date: Tue, 12 Nov 2024 00:54:34 +0000
Message-ID: <353041.c2469370137@nixpkgs.nixlore.dev>
In-Reply-To: <353041@nixpkgs.nixlore.dev>
References: <353041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353041#issuecomment-2469370137
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @symphorien, this package (`sgx-psw`) only includes the `aesmd` service. The PCCS service is not included, so there should be no breaking change. The upstream changelog is a bit confusing as it covers both this package and some other packages, like `sgx-sdk` and `ipp-crypto`.
