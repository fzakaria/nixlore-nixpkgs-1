From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] or-tools: 9.7 -> 9.11
Date: Thu, 19 Sep 2024 09:36:29 +0000
Message-ID: <327509.c2360501240@nixpkgs.nixlore.dev>
In-Reply-To: <327509@nixpkgs.nixlore.dev>
References: <327509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327509#issuecomment-2360501240
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading to 9.10+ is currently impossible in Nixpkgs, as Python support for `protobuf 26+` is still broken here.

Another problem with recent `or-tools` is as follows: `or-tools 9.11` requires `abseil-cpp 20240722.0`, while its dependency `pybind11_abseil` requires `abseil-cpp 20230802.0`. So you can imagine that it's simply impossible to build `or-tools` without massive patches...
