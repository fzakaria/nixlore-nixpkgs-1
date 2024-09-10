From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: bump required Bash version from 4 to 5
Date: Tue, 10 Sep 2024 17:27:34 +0000
Message-ID: <340765.c2341551921@nixpkgs.nixlore.dev>
In-Reply-To: <340765@nixpkgs.nixlore.dev>
References: <340765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340765#issuecomment-2341551921
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we use features that require bash 4.4 or bash 5, we can't claim to support bash 4, so :+1:.

> but some even require Bash >5.0, e.g. cargoBuildHook uses ${var@U} from 5.1.

Does this mean we need to check for at least 5.1, too?
