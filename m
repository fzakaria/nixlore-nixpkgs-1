From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings.escapeGlob: init
Date: Tue, 24 Dec 2024 10:22:41 +0000
Message-ID: <367502.c2560953315@nixpkgs.nixlore.dev>
In-Reply-To: <367502@nixpkgs.nixlore.dev>
References: <367502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367502#issuecomment-2560953315
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I realized during the documentation update that there's no library function like `lib.escapeRegex` that can "escape" a literal path containing wildcard characters and make it glob literally, hence this PR.

Is this of theoretical relevance only so far, or have you found any real use-cases for it already?

The escaping can always be done manually as well, right? So I'd say we should only introduce a helper function for it once we actually have need for it.
