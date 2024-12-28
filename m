From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (Flake) Build failure: edencommon (and therefore watchman) on arm64-darwin intermittently fails to build on master
Date: Sat, 28 Dec 2024 11:50:47 +0000
Message-ID: <368745.c2564305597@nixpkgs.nixlore.dev>
In-Reply-To: <368745@nixpkgs.nixlore.dev>
References: <368745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368745#issuecomment-2564305597
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah we’ve been playing whack‐a‐mole with these flaky Facebook tests sadly. We haven’t had to skip any tests in `edencommon` so far but If this one has come up on Hydra we should probably throw it on the pile…
