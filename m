From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.dbus-fast: 2.21.1 -> 2.21.2
Date: Tue, 14 May 2024 16:24:29 +0000
Message-ID: <310371.c2110645644@nixpkgs.nixlore.dev>
In-Reply-To: <310371@nixpkgs.nixlore.dev>
References: <310371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310371#issuecomment-2110645644
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should probably target staging, due to the mass rebuild.

No need for `staging` as a large part of the rebuild are Home Assistant tests and they are cheap to build.

> Did you investigate the home-assistant-component-tests failure?

Was fixed by pinning the module in question.
