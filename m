From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Tue, 05 Nov 2024 07:52:10 +0000
Message-ID: <272838.c2456464464@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-2456464464
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks, learned something new. I "enabled" `cudaSupport` by building `tensorflowWithCuda` before, which did not trigger this. Should be fixed now.

Yes, they are slightly different.
`tensorflowWithCuda` only overrides the `cudaSupport` argument for the `tensorflow` package, while enabling `cudaSupport` globally will affect the entire `nixpkgs` package set.
