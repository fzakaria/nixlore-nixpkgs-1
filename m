From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwvucontrol: 0.2 -> 0.3.1
Date: Fri, 22 Mar 2024 06:44:50 +0000
Message-ID: <297581.c2014457014@nixpkgs.nixlore.dev>
In-Reply-To: <297581@nixpkgs.nixlore.dev>
References: <297581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297581#issuecomment-2014457014
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

☑️ built and tested for x86_64-linux.

upstream pwvucontrol uses the wireplumber.rs library. i wondered if maybe i could just `cargo update` & fix this upstream, but seems [the bindings themselves don't exist for 0.5 yet](https://github.com/arcnmx/wireplumber.rs/issues/35). so pinning to 0.4 as you've done seems appropriate.
