From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove unused occurence of fetchFromGitHub argument
Date: Thu, 30 May 2024 05:25:20 +0000
Message-ID: <314910.c2138707293@nixpkgs.nixlore.dev>
In-Reply-To: <314910@nixpkgs.nixlore.dev>
References: <314910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314910#issuecomment-2138707293
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > After this gets merged, it should probably be added to `.git-blame-ignore-revs`, ty for noticing and fixing this :D
> 
> Maybe the whole list of commits from #313981 should gets git blame ignored. In that case, it might be better to deal with it once the whole issue is done?

I don't see why they would need to be tied together to be honest, i think it's much better to just get it done as it comes. Let's move that discussion to the issue thou, I don't think it should block this.
