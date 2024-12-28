From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.6.0 -> 0.6.1
Date: Sat, 28 Dec 2024 08:50:00 +0000
Message-ID: <366178.c2564271956@nixpkgs.nixlore.dev>
In-Reply-To: <366178@nixpkgs.nixlore.dev>
References: <366178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366178#issuecomment-2564271956
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some pull requests open with Dioxus to try to make building - in particular building manually without the cli tool on nix - easier.

https://github.com/DioxusLabs/dioxus/pull/3419
https://github.com/DioxusLabs/dioxus/pull/3429

There is an issue opened saying it should be possible to have it lookup wasm-bindgen in the path instead of automatically downloading it. Nothing has come of it yet though.

https://github.com/DioxusLabs/dioxus/issues/3411
