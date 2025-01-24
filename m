From: "sakuexe" <sakuexe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tailwindcss v4.0
Date: Fri, 24 Jan 2025 17:15:57 +0000
Message-ID: <374004.c2613021654@nixpkgs.nixlore.dev>
In-Reply-To: <374004@nixpkgs.nixlore.dev>
References: <374004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374004#issuecomment-2613021654
X-GitHub-Login: sakuexe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could be very wrong on this, but to me it would make more sense having the latest stable version be the tailwindcss package. Having other versions is a good idea though!

Maybe it would be clearer for users to have the specific versions as their own packages while keeping the main one as the latest stable? It would then be user friendly, since you could assume that the version without the numbering is the latest and the numbered ones would be legacy/beta versions for example. (something like `tailwindcss_v3`).

But again, that's just my opinion and I would definitely like to hear other people's as well.
