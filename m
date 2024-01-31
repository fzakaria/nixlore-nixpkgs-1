From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 14.0.1 -> 15.0.0
Date: Wed, 31 Jan 2024 20:56:20 +0000
Message-ID: <284936.c1919944075@nixpkgs.nixlore.dev>
In-Reply-To: <284936@nixpkgs.nixlore.dev>
References: <284936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284936#issuecomment-1919944075
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we need to apply https://github.com/dask/dask/commit/0fef8dcbba97aacb68cff7f8c836ff920d8d2e89 preferrably by bumping to [2024.1.0](https://github.com/dask/dask/releases/tag/2024.1.0) or [2023.12.1](https://github.com/dask/dask/releases/tag/2023.12.1)
cc @GaetanLepage
