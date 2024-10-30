From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-staging: init
Date: Wed, 30 Oct 2024 15:37:23 +0000
Message-ID: <352403.c2447576445@nixpkgs.nixlore.dev>
In-Reply-To: <352403@nixpkgs.nixlore.dev>
References: <352403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352403#issuecomment-2447576445
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed. Rust and Cargo, something exercising CMake and Meson (brought in already by the Darwin `stdenv`, but not sure about the Linux one, and Meson in particular is a pretty slow build thanks to its tests and OpenLDAP), and a couple essential leaf packages as a sanity test are the additional things I’d like to see in here. I was thinking that it would be best to start minimal and see how it goes before expanding, but if you think it’d be fine on Hydra to throw those in then I’d be happy to.
