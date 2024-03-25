From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build flutter app with flutter 3.19 new Gradle structure
Date: Mon, 25 Mar 2024 14:43:55 +0000
Message-ID: <289936.c2018167119@nixpkgs.nixlore.dev>
In-Reply-To: <289936@nixpkgs.nixlore.dev>
References: <289936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289936#issuecomment-2018167119
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you @FlafyDev. I am interested in contributing to the `nixpkgs`. Would it be sensible for me to create a test which creates a new Flutter app and attempts to build it in the several available modes (`aar apk appbundle bundle linux web `)? It sees this test would prevent breaking changes such as the one that led to this issue.

Creating tests would definitely be helpful! There is an issue about it https://github.com/NixOS/nixpkgs/issues/262507.
Though currently there isn't a way to build a Flutter apk in a pure Nix derivation, so the tests would most likely need to be impure and I don't know if you can do it in Nixpkgs.
