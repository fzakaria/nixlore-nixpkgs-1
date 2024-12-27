From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 04:24:47 +0000
Message-ID: <368404.c2563300180@nixpkgs.nixlore.dev>
In-Reply-To: <368404@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#issuecomment-2563300180
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That's something best taken upstream to get a proper build option to use the system version.
> 
> Zig already has this option built in via its `-fsys` flag (which upstream also mentions in the comment above the one I linked). It should only require that and adding the packages to buildInputs
> 
> I'm also _pretty sure_ this is intended for packagers, judging by the comment saying it's only not a default due to the lack of package availability in other distros/repos

At this point, I'd like to get the current package merged. Once that's done we can refine things in follow-up commits.
