From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer8: fix build with noBrokenSymlinks
Date: Sun, 09 Feb 2025 17:40:20 +0000
Message-ID: <380309.c2646431746@nixpkgs.nixlore.dev>
In-Reply-To: <380309@nixpkgs.nixlore.dev>
References: <380309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380309#issuecomment-2646431746
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I should have been more precise.

> It fixes the build failure caused by #370750. 

Yes, I understand that part.

> I tested the package and it works.

I assumed that, yes.

> Either `${fhs-env}/usr` never existed or it was removed in some update or refactor.

This is what we should get more info on. I'm not happy with "it probably was that way". Let's find out, if we can. We should have at least a reasonable amount of understanding why this happens and why this is the right fix.
