From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goModule: allow passing in NIX_GIT_SSL_CAINFO
Date: Thu, 30 Nov 2023 10:25:05 +0000
Message-ID: <266643.c1833482336@nixpkgs.nixlore.dev>
In-Reply-To: <266643@nixpkgs.nixlore.dev>
References: <266643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266643#issuecomment-1833482336
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think https://github.com/NixOS/nixpkgs/pull/271161 is a better way to solve this problem, then we can use the standard envvar instead of inventing a new one just for git fetching.
