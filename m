From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {easytier,lightningcss,minijinja,proto,qir-runner,tooling-language-server}: fix aarch64-linux build
Date: Fri, 07 Mar 2025 08:17:16 +0000
Message-ID: <387733.c2705808212@nixpkgs.nixlore.dev>
In-Reply-To: <387733@nixpkgs.nixlore.dev>
References: <387733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387733#issuecomment-2705808212
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should this be done at the `buildRustThingy` level? Seems a bit arbitrary to be repeating a one-liner across a swath of projects instead of making it a flag (or doing this automatically).
