From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Fri, 15 Aug 2025 19:37:38 +0000
Message-ID: <417048.c3192537002@nixpkgs.nixlore.dev>
In-Reply-To: <417048@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#issuecomment-3192537002
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not very familiar with yarn packaging, but is there no way to avoid vendoring that huge lock file?
Is there a reason that we can't use the upstream one with the offline cache stuff that I see other packages using?
