From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] grpc: add coments about updating related python packages for compatibility
Date: Sun, 20 Oct 2024 12:35:48 +0000
Message-ID: <349050.c2424905974@nixpkgs.nixlore.dev>
In-Reply-To: <349050@nixpkgs.nixlore.dev>
References: <349050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349050#issuecomment-2424905974
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you consider perhaps having more of a "functional" test - i.e. testing the actual functionality that breaks when there's a version mismatch? I'm considering what might happen if e.g. there is a `grpc` release `x.y.z.1` that doesn't get a corresponding python release, or someone changes a build flag (or adds a patch?) to either `grpc` or the python package that makes it incompatible with the other, while still matching versions.
