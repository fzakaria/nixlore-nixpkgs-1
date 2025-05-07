From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: build failure as of `8ddddcd3`
Date: Wed, 07 May 2025 16:49:54 +0000
Message-ID: <404199.c2859294590@nixpkgs.nixlore.dev>
In-Reply-To: <404199@nixpkgs.nixlore.dev>
References: <404199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404199#issuecomment-2859294590
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching this. I tried to resolve this for a solid 30ish mins the other day, and wasn't able to make any progress. I think we'll need someone to take a look at it that better understands what `buildNpmPackage` is doing under the hood, etc.
