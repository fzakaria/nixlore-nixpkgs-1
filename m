From: "MilesCranmer" <MilesCranmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] Get julia working on aarch64-darwin
Date: Sat, 08 Jun 2024 18:57:47 +0000
Message-ID: <317900.c2156140737@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900#issuecomment-2156140737
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also trying the earlier suggestion of just putting `darwin` (and `xcbuild`) directly in `nativeBuildInputs`. It seems to say that `darwin` is impure, but `darwin.DarwinTools` is okay. Let's see...
