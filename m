From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] python312Packages.opentelemetry-instrumentation-grpc: fix build
Date: Sun, 29 Dec 2024 15:49:50 +0000
Message-ID: <367531.c2564764515@nixpkgs.nixlore.dev>
In-Reply-To: <367531@nixpkgs.nixlore.dev>
References: <367531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367531#issuecomment-2564764515
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367531`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python311Packages.bentoml
- python311Packages.bentoml.dist
- python312Packages.bentoml
- python312Packages.bentoml.dist

  :x: 2 packages failed to build:

- openllm
- openllm.dist

  :white_check_mark: 4 packages built:

- python311Packages.opentelemetry-instrumentation-grpc
- python311Packages.opentelemetry-instrumentation-grpc.dist
- python312Packages.opentelemetry-instrumentation-grpc
- python312Packages.opentelemetry-instrumentation-grpc.dist
