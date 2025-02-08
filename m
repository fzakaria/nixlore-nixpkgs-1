From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: fix broken symlink from doc to out
Date: Sat, 08 Feb 2025 18:45:43 +0000
Message-ID: <380425.c2645899721@nixpkgs.nixlore.dev>
In-Reply-To: <380425@nixpkgs.nixlore.dev>
References: <380425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380425#issuecomment-2645899721
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An alternative would be to just remove the symlink (I checked and ?function still outputs help text), since giac searches for the aide_cas in multiple places and succeeds in finding it anyway.

If that works, let's do that instead!
