From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: fix remote development server
Date: Tue, 12 Mar 2024 17:23:46 +0000
Message-ID: <284857.c1992180638@nixpkgs.nixlore.dev>
In-Reply-To: <284857@nixpkgs.nixlore.dev>
References: <284857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284857#issuecomment-1992180638
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @Kiskae I tried reverting some patches. `idea-ultimate` is now working, but `nixpkgs-review` is now complaining about failing to apply a diff without pointing out which package failed to build. Could you please help investigate into it?
> > 
> > 
> > I can't reproduce any build errors. if you're still experiencing an issue you will need to share the console output.
> 
> I'll try cloning nixpkgs again to see if the error persists. It's likely to be an issue with my local repository settings.

Yeah it's just my local repo. Re-cloned nixpkgs and it works again.
@Kiskae I've replied to your comments on the code. Otherwise I think this PR is ready to be merged.
