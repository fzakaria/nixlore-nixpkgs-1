From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renode: add aarch64-darwin support
Date: Sat, 12 Dec 2026 13:22:34 +0000
Message-ID: <600942.r6313056203@nixpkgs.nixlore.dev>
In-Reply-To: <600942@nixpkgs.nixlore.dev>
References: <600942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600942#pullrequestreview-6313056203
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux only (see https://github.com/NixOS/nixpkgs/pull/600942#issuecomment-7635599716). The trailing \ in the darwin renode-test makeWrapper call is a non-blocking nit.

Reviewed-by: otavio <otavio@users.noreply.github.com>
