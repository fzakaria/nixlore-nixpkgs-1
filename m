From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buildPythonPackage: Enable direct attribute overriding via overrideAttrs (the non-staging ones)
Date: Tue, 11 Mar 2025 21:28:08 +0000
Message-ID: <376372.c2715747306@nixpkgs.nixlore.dev>
In-Reply-To: <376372@nixpkgs.nixlore.dev>
References: <376372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376372#issuecomment-2715747306
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package `ansible-later` fails to build on the `master` branch (see issue #388909). Let's try again without it.

@ofborg build ansible ansible-lint ansible-navigator ansible_2_16 ansible_2_17 ansible_2_18 molecule python312Packages.ansible-compat python312Packages.ansible-core python312Packages.ansible-kernel python312Packages.ansible-runner python312Packages.ansible-vault-rw python312Packages.molecule python312Packages.pytest-ansible python312Packages.pytest-testinfra scap-security-guide
