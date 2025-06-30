From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Freecad: fix build with vtk 9.5
Date: Mon, 30 Jun 2025 16:18:54 +0000
Message-ID: <421276.c3019829657@nixpkgs.nixlore.dev>
In-Reply-To: <421276@nixpkgs.nixlore.dev>
References: <421276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421276#issuecomment-3019829657
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this actually necessary yet? As far as i can tell, vtk is on 9.2.6 and not even your vtk bump (https://github.com/NixOS/nixpkgs/pull/407910) does 9.5. Also, CI is failing...

I'll look at this in more detail later, but some more explanation would be nice.
