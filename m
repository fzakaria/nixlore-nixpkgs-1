From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc-wasm32: fix build
Date: Mon, 04 Dec 2023 12:03:09 +0000
Message-ID: <272024.c1838496711@nixpkgs.nixlore.dev>
In-Reply-To: <272024@nixpkgs.nixlore.dev>
References: <272024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272024#issuecomment-1838496711
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW the real fix here is https://github.com/NixOS/nixpkgs/pull/271494, but it's probably not a good idea to backport that one, so this is an interim fix.
