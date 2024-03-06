From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: fix evaluation with cudaSupport
Date: Wed, 06 Mar 2024 21:11:26 +0000
Message-ID: <291874.c1981793349@nixpkgs.nixlore.dev>
In-Reply-To: <291874@nixpkgs.nixlore.dev>
References: <291874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291874#issuecomment-1981793349
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand how this slipped in https://github.com/NixOS/nixpkgs/pull/260745 (great work `@autrimpo`, tanks!),

Ah... that's because the cuda variant isn't evaluated by Ofborg. We probably checked the patch manually, updated something, and never rechecked
