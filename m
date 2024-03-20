From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: add cloudHypervisorSupport
Date: Wed, 20 Mar 2024 18:45:11 +0000
Message-ID: <297475.r1949772996@nixpkgs.nixlore.dev>
In-Reply-To: <297475@nixpkgs.nixlore.dev>
References: <297475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297475#pullrequestreview-1949772996
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please just generalize the `projectDscPath` and `fwPrefix` and make it an input and make it default to `OVMF` and the classical table for all platforms.

Enabling Cloud Hypervisor support means passing `callPackage OVMF { projectDscPath = "OvmfPkg/CloudHv/CloudHvX64.dsc"; fwPrefix = "CLOUDHV"; }` then.
