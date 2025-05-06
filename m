From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Tue, 06 May 2025 18:05:29 +0000
Message-ID: <404663.c2855478207@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-2855478207
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `meta.license = lib.licenses.unfree` to at band-aid inherited licensing issues

every day we inch closer to `lib.licenses.illegal`.

I think removal is probably the way to go here. I know a lot of people like Ventoy, but they really shouldn't be using it.
