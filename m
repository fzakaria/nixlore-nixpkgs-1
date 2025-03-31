From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ociTools: rework OCI image building
Date: Mon, 31 Mar 2025 18:18:45 +0000
Message-ID: <390624.c2767041228@nixpkgs.nixlore.dev>
In-Reply-To: <390624@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624#issuecomment-2767041228
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-instantiate` should produce the exact same derivation locally. If it doesn't, we have much bigger problems than a stalled PR... ;)
