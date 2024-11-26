From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: private-gpt: tensorflow-2.13.0 not supported for interpreter python3.12
Date: Tue, 26 Nov 2024 19:51:46 +0000
Message-ID: <345475.c2501796162@nixpkgs.nixlore.dev>
In-Reply-To: <345475@nixpkgs.nixlore.dev>
References: <345475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345475#issuecomment-2501796162
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like tensorflow was updated to point to tensorflow-bin (https://github.com/NixOS/nixpkgs/pull/345658). This no longer has a build failure.
