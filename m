From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] filebot: 5.1.4 -> 5.1.5
Date: Sun, 25 Aug 2024 20:50:50 +0000
Message-ID: <336870.c2308989232@nixpkgs.nixlore.dev>
In-Reply-To: <336870@nixpkgs.nixlore.dev>
References: <336870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336870#issuecomment-2308989232
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are indeed permitted but the question is whether it makes sense to do so.

For unstable, the mantra is to get all packages to the newest stable upstream releases on a best-effort basis with no regard for timing other than inter-compatibility. 

In stable release however, you generally keep everything as is and only backport important fixes or updates that must be made available to stable users or else they will have a really bad time (i.e. security, critical bugfixes). This is realised through an explicit branch-off.

My question is whether you want to backport this because it fixes an important bug that users would definitely want to see fixed quickly (i.e. a critical bug) or whether it's merely for the sake of keeping stable up to date with the newest small fixes and features. The latter contradicts the goal of the stable release; IMV it's supposed to be the unchanged initial state released in May with the minimal set of updates that are necessary.
