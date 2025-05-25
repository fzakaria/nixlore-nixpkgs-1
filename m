From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we deal with AI-generated issues?
Date: Sun, 25 May 2025 16:03:24 +0000
Message-ID: <410741.c2907915201@nixpkgs.nixlore.dev>
In-Reply-To: <410741@nixpkgs.nixlore.dev>
References: <410741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410741#issuecomment-2907915201
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * Copilot will never be able to actually run `nix-info` on the reporter's system or generate something that is even remotely correct.
> 
> Why not?

Because, unless you use some agent which is ran locally and allowed to run commands automatically (and assuming that they copy the output exactly in the first place without drawing "conclusions themselves"), it will just make up something.
