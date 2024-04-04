From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: enable cross-compilation
Date: Thu, 04 Apr 2024 02:30:15 +0000
Message-ID: <275560.c2036031425@nixpkgs.nixlore.dev>
In-Reply-To: <275560@nixpkgs.nixlore.dev>
References: <275560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275560#issuecomment-2036031425
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as superseded by #301416.

Anything outside the scope of cross-compilation lives on in my out-of-tree copy of `cuda-modules`, where I am working on moving more evaluation into the module system to avoid infinite recursion errors by essentially forcing two stages of evaluation: https://github.com/ConnorBaker/cuda-modules.
