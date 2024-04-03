From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 8.6.0 -> 8.7.1
Date: Wed, 03 Apr 2024 19:14:35 +0000
Message-ID: <299580.c2035394047@nixpkgs.nixlore.dev>
In-Reply-To: <299580@nixpkgs.nixlore.dev>
References: <299580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299580#issuecomment-2035394047
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want to ensure we don't break withRustls I suggest you add a target to passthru.tests that builds covers this.

There is a [passthru test](https://github.com/NixOS/nixpkgs/blob/a41e12cc9de23baf4c8ae8f6b22e659a2515f861/pkgs/development/libraries/rustls-ffi/default.nix#L31) in the `rustls-ffi` derivation for curl & apache HTTPD w/ the feature activated. Is the suggestion to add one in reverse in the curl derivation? (_I'm not especially familiar with the passthru test mechanism_).
