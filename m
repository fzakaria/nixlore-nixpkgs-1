From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: build from source
Date: Sun, 28 Jul 2024 08:40:04 +0000
Message-ID: <327592.c2254396380@nixpkgs.nixlore.dev>
In-Reply-To: <327592@nixpkgs.nixlore.dev>
References: <327592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327592#issuecomment-2254396380
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly, the `createExe` task does not run on `x86_64-linux` (see [logs](https://logs.ofborg.org/?key=nixos/nixpkgs.327592&attempt_id=f7bab8f2-d774-4d92-93fd-7595a8fc03a7)) but does run on `aarch64-darwin` (see [logs](https://logs.ofborg.org/?key=nixos/nixpkgs.327592&attempt_id=7c1861af-65a1-48ba-8534-46119eaf6906)). Do you know if this is caused by Grade itself, Gradle tooling in nixpkgs, or by the configuration of upstream, @chayleaf?
