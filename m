From: "haraldh" <haraldh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf-c: unstable-2023-07-08 -> 1.5.0
Date: Fri, 26 Jan 2024 12:25:43 +0000
Message-ID: <283783.c1911991878@nixpkgs.nixlore.dev>
In-Reply-To: <283783@nixpkgs.nixlore.dev>
References: <283783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283783#issuecomment-1911991878
X-GitHub-Login: haraldh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split out `dev` and `lib` and added a workaround for the `unbound` configure script, expecting both `include` and `lib` dirs in the same base path.
   
Rerouted the unbound configure path for protobufc to the `dev` subpackage.

Fixed anbox package moving protobufc to `nativeBuildInputs`, because
the `proto-c` tool is used at `build-time`.
