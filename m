From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkpointBuildTools.prepareCheckpointBuild: stop at `installPhase`
Date: Wed, 13 Mar 2024 12:51:53 +0000
Message-ID: <295594.r1934085788@nixpkgs.nixlore.dev>
In-Reply-To: <295594@nixpkgs.nixlore.dev>
References: <295594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295594#pullrequestreview-1934085788
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thank you for the contribution!

I left some thoughts.

From my perspective,  the change looks reasonable because, in the prepare step,  all phases after the install phase operate on non meaningful data or even garbage.

@roberth can you have a look here too ?
