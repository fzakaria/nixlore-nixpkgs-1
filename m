From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] healthchecks: preserve `packageOverrides` for `python3` in the `<pkg>.override` interface
Date: Mon, 05 May 2025 01:29:04 +0000
Message-ID: <404227.c2849697378@nixpkgs.nixlore.dev>
In-Reply-To: <404227@nixpkgs.nixlore.dev>
References: <404227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404227#issuecomment-2849697378
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of making the override of the override work, why don't we apply the override to the package?
