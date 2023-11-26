From: "jcf" <jcf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Remove more GraalVM references
Date: Sun, 26 Nov 2023 11:33:34 +0000
Message-ID: <269479.c1826759036@nixpkgs.nixlore.dev>
In-Reply-To: <269479@nixpkgs.nixlore.dev>
References: <269479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269479#issuecomment-1826759036
X-GitHub-Login: jcf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada as requested, I've combined the reference-removal logic.

And I've built packages locally to verify that both references to GraalVM are removed and that any provided `postInstall` is combined correctly.
