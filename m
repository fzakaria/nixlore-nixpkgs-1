From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: big opengl cleanups
Date: Sun, 23 Jun 2024 18:27:20 +0000
Message-ID: <320228.c2185262541@nixpkgs.nixlore.dev>
In-Reply-To: <320228@nixpkgs.nixlore.dev>
References: <320228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320228#issuecomment-2185262541
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, not sure how I missed this. This is great and indeed long overdue, thank you @K900!

Regarding the naming, I think `hardware.graphics` isn't much different from `hardware.opengl` and about as misleading. As you say it's not "just gpus", and it's not "just graphics". I still like `hardware.drivers` (personal preference: [`hardware.impure-drivers`](https://github.com/NixOS/nixpkgs/pull/276558)) as the most precise so far. I am not concerned with how much or little information this name conveys to an uninformed reader on the first encounter. NixOS is in the process of establishing essentially a new concept here: separating pure dependencies/services from those that must be kept impure. As long as the new name (whatever it be) makes sense, is reasonably documented and pointed at with `mkRenamedOptionModule`, it's perfectly reasonable to introduce a new term once in a while.
