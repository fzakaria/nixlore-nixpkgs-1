From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [23.11] Backport Electron updates, init electron_29, init electron_28-bin, init electron_29-bin
Date: Thu, 04 Apr 2024 18:38:36 +0000
Message-ID: <301322.c2037928640@nixpkgs.nixlore.dev>
In-Reply-To: <301322@nixpkgs.nixlore.dev>
References: <301322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301322#issuecomment-2037928640
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yu-re-ka does the build just fail because it takes too long?

EDIT: also I had one doubt about `v8_scriptormodule_legacy_lifetime` - it okay to leave it for 23.11 or should we also remove it here?
