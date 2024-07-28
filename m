From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sun, 28 Jul 2024 12:45:57 +0000
Message-ID: <330303.c2254506993@nixpkgs.nixlore.dev>
In-Reply-To: <330303@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#issuecomment-2254506993
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we got a fully functioning build, I think we should discuss how to package all of this.
There are three major changes here:
- a version bump
- a code refactor 
- The changes necessary for darwin

The first two warrant testing by the Linux maintainers. 

Should we split it three commits? Maybe even three PRs?
