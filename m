From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: bump required Bash version from 4 to 5
Date: Wed, 11 Sep 2024 01:45:58 +0000
Message-ID: <340765.c2342451842@nixpkgs.nixlore.dev>
In-Reply-To: <340765@nixpkgs.nixlore.dev>
References: <340765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340765#issuecomment-2342451842
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>>but some even require Bash >5.0, e.g. cargoBuildHook uses ${var@U} from 5.1.
>
>Does this mean we need to check for at least 5.1, too?

In this particular case, we can use `${var^^}` (Bash 4.0) instead of `${var@U}` 😅
