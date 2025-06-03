From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: Switch to upstream build system: ninja
Date: Tue, 03 Jun 2025 18:54:23 +0000
Message-ID: <405384.c2936742187@nixpkgs.nixlore.dev>
In-Reply-To: <405384@nixpkgs.nixlore.dev>
References: <405384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405384#issuecomment-2936742187
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mostly to be closer to upstream in how they build mumble.

See:
- [ci/azure-pipelines/install-environment_linux.bash](https://github.com/mumble-voip/mumble/blob/41e381db6241cd6bfb02061e7096f71266c7937d/.ci/azure-pipelines/install-environment_linux.bash#L13)
- [.ci/azure-pipelines/build_linux.bash](https://github.com/mumble-voip/mumble/blob/41e381db6241cd6bfb02061e7096f71266c7937d/.ci/azure-pipelines/build_linux.bash#L28)
