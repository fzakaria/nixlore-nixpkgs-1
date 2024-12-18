From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [Backport release-24.11] dotnet: migrate nuget lockfiles to JSON
Date: Wed, 18 Dec 2024 20:03:38 +0000
Message-ID: <366269.c2552168268@nixpkgs.nixlore.dev>
In-Reply-To: <366269@nixpkgs.nixlore.dev>
References: <366269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366269#issuecomment-2552168268
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be reasonable to re-generate json lockfiles for those packages too, and amend the treewide commit?

I sort of don't think it's worth the effort, because it's mostly due to packages that have already made changes that weren't backported.  If someone wants to do it though, I have no problem with that.
