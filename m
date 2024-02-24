From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't access plain text/HTML email body composers in Evolution
Date: Sat, 24 Feb 2024 12:48:07 +0000
Message-ID: <291094.c1962355697@nixpkgs.nixlore.dev>
In-Reply-To: <291094@nixpkgs.nixlore.dev>
References: <291094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291094#issuecomment-1962355697
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to reproduce on nixos-unstable (cbc4211f0afffe6dfd2478a62615dd5175a13f9a) when I run `nix-build -A evolution` and run `result/bin/evolution`. The field focuses just fine (though I have Plain text by default).

Maybe rather than bisecting evolution, you could try to bisect nixpkgs revisions? https://channels.nix.gsc.io/

In my experience, WebKitGTK is quite finicky and might be easily broken e.g. by changes in GPU stack.
