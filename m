From: "samfundev" <samfundev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Sat, 04 Jan 2025 13:45:25 +0000
Message-ID: <368427.c2571309259@nixpkgs.nixlore.dev>
In-Reply-To: <368427@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#issuecomment-2571309259
X-GitHub-Login: samfundev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the reason that LFS is taking so long is because it's downloading prebuilt binaries in JustCef. I'm currently using the prebuilt binaries, but perhaps we could skip LFS all together if JustCef was included as part of the build. I could try looking into building that instead of using the prebuilt binaries, but it looks somewhat complicated.
