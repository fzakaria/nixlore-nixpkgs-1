From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Resolve mktemp and rm path before resetting $PATH
Date: Fri, 01 Dec 2023 01:53:45 +0000
Message-ID: <271159.c1835285558@nixpkgs.nixlore.dev>
In-Reply-To: <271159@nixpkgs.nixlore.dev>
References: <271159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271159#issuecomment-1835285558
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please consider this solution instead:

- https://github.com/NixOS/nixpkgs/pull/271339/commits/baa7dfd14770b14a8d22e619cbf90a948bb6f7c0

From PR

- https://github.com/NixOS/nixpkgs/pull/271339

which includes

- https://github.com/NixOS/nixpkgs/pull/266838
