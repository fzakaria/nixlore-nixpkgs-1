From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitversion: init at 5.12.0
Date: Sat, 09 Mar 2024 07:00:30 +0000
Message-ID: <289799.c1986762116@nixpkgs.nixlore.dev>
In-Reply-To: <289799@nixpkgs.nixlore.dev>
References: <289799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289799#issuecomment-1986762116
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To help a bit and give additional context, as I am using that tool as work

> I tried to just run it, but that didn't seem to work:


> For the second part have try to execute it into a git repository ?

cwd in a git repo and execute git version. It will spit out a Semver based on your branches and commits. (So be specific it will spit out a bunch of different variants). How to calculate can be tuned by a configuration (but I see that out of scope for tests here as that is internal logic of gitversion)
