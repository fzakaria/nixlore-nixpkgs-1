From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riscv{32,64}-embedded: build multilib gcc by default
Date: Wed, 19 Mar 2025 00:47:13 +0000
Message-ID: <378811.c2735032711@nixpkgs.nixlore.dev>
In-Reply-To: <378811@nixpkgs.nixlore.dev>
References: <378811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378811#issuecomment-2735032711
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like we've explicitly prevented this from happening now...

[`17c01aa` (#380325)](https://github.com/NixOS/nixpkgs/pull/380325/commits/17c01aad84c52457a5dd20fa609d872d156fa5be)

(Which has also broken me on unstable when manually asking for multilib? @K900). It seems to have snuck in with other changes..
