From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.24 -> 0.4.28
Date: Fri, 08 Mar 2024 09:29:59 +0000
Message-ID: <291705.c1985351760@nixpkgs.nixlore.dev>
In-Reply-To: <291705@nixpkgs.nixlore.dev>
References: <291705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291705#issuecomment-1985351760
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current situation:

- `x86_64-linux`:
  - [x] `jaxlib`
  - [x] `jaxlib-bin`
  - [ ] `jax` ([Fails at import](https://github.com/NixOS/nixpkgs/pull/291705#issuecomment-1985330032))
- `x86_64-linux` CUDA:
  - [ ] `jaxlib` ([Fails at bazed dependencies step](https://github.com/NixOS/nixpkgs/pull/291705#issuecomment-1985293437))
  - [ ] `jaxlib-bin`
  - [ ] `jax`
- `aarch64-linux`:
  - [x] `jaxlib`
  - [x] `jaxlib-bin`
  - [ ] `jax` ([Fails at import](https://github.com/NixOS/nixpkgs/pull/291705#issuecomment-1985330032))
