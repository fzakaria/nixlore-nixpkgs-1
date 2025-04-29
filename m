From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: pass check-related args whenever specified
Date: Tue, 29 Apr 2025 22:38:05 +0000
Message-ID: <376060.c2840389864@nixpkgs.nixlore.dev>
In-Reply-To: <376060@nixpkgs.nixlore.dev>
References: <376060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376060#issuecomment-2840389864
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python3Packages.pygments
@ofborg build python3Packages.torchmetrics
@ofborg build python3Packages.mlflow
@ofborg build python3Packages.libcst
@ofborg build python3Packages.build
@ofborg build python3Packages.opentelemetry-sdk
