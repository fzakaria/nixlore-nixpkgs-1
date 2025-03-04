From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Tue, 04 Mar 2025 19:13:03 +0000
Message-ID: <387072.c2698661399@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2698661399
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @infinisil @SuperSandro2000, @jtojnar as author of nixpkgs-hammering

idk who else should be tagged, but please feel free to share this with the correct people. This behaviour is incredibly frustrating as someone submitting code and if we want to actually have consistent code, we are going to have to enforce it with tooling, there is no way to scale the manual review processes *and certainly not with unwritten style guides*. Only since becoming a committer do I feel emboldened to tell people to cut it out and take it up with a style guide.

Some other examples of annoying review comments (which are correct!! we just need to do them as a tooling assisted migration) include:
- `env` for environment variables
- `hash` in place of `sha256` for fixed-output derivations
