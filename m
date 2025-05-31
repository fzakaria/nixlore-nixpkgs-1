From: "agvantibo-again" <agvantibo-again@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pencil2d: add ffmpeg dependency; fix build id
Date: Sat, 31 May 2025 06:00:50 +0000
Message-ID: <411080.c2924422661@nixpkgs.nixlore.dev>
In-Reply-To: <411080@nixpkgs.nixlore.dev>
References: <411080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411080#issuecomment-2924422661
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds I have a feeling that hacking in the *actual* build time would hurt reproducibility. Would it be a good idea to hard-code in the packaging time, and leave a comment detailing that this value is the last time of changes introduced to the package? Would there be any way of automating that via the nixpkgs infrastructure?

I looked around for a while, but my google-fu is failing me, surely this is not the only package with build dates that need to be handled...
