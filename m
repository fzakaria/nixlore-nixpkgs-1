From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vesktop: revert to electron_33
Date: Tue, 11 Feb 2025 17:24:45 +0000
Message-ID: <380991.c2651530107@nixpkgs.nixlore.dev>
In-Reply-To: <380991@nixpkgs.nixlore.dev>
References: <380991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380991#issuecomment-2651530107
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange Passing `--js-flags=--no-decommit-pooled-pages` to Vesktop does fix the issue for me. This issue will also be fixed by a [pending Electron PR](https://github.com/electron/electron/pull/45571) using the same workaround, so the wrapper would only need to be a stopgap until that propagates to the next Electron release.
