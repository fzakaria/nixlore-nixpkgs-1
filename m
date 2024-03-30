From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dotnet: add feature bands
Date: Sat, 30 Mar 2024 22:10:20 +0000
Message-ID: <299822.c2028480680@nixpkgs.nixlore.dev>
In-Reply-To: <299822@nixpkgs.nixlore.dev>
References: <299822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299822#issuecomment-2028480680
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Using the source-built sdk causes fetch-deps to add some dependencies, which I'll need to investigate.
> 
> Thanks, I didn't realize there were binary sdks and source-built ones. Is that documented somewhere?

It is a recent effort by @corngood, long term the objective is to use only source build so we stop having issues due to nix quirks.

The difference is that `{sdk,runtime,aspect}_X_Y` *currently* are the binary releases from MS but patched to work in Nix and the `dotnet_X` are the source built releases.

Currently we have source builds for 8.0.1xx and 9.0 thanks to the wonderful efforts by @corngood
