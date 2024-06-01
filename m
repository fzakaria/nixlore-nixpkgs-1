From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.gssapi: disable tests on darwin
Date: Sat, 01 Jun 2024 12:33:02 +0000
Message-ID: <313666.c2143432979@nixpkgs.nixlore.dev>
In-Reply-To: <313666@nixpkgs.nixlore.dev>
References: <313666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313666#issuecomment-2143432979
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`release-24.05` should be fine, as `python311Packages.gssapi` doesn't evaluate before this change, and `nixos-24.05` channel bumps do not depend on darwin at all.
