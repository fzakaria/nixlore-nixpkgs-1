From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.meilisearch` doesn't respect `system.stateVersion`
Date: Wed, 02 Apr 2025 03:00:09 +0000
Message-ID: <327978.c2771222254@nixpkgs.nixlore.dev>
In-Reply-To: <327978@nixpkgs.nixlore.dev>
References: <327978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327978#issuecomment-2771222254
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, just tried briefly and it looks there is a problem with a file not vendored properly. It looks like a git dependency.
