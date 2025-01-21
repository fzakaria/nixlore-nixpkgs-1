From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grist-core: init package and module
Date: Tue, 21 Jan 2025 14:58:10 +0000
Message-ID: <322633.c2604965367@nixpkgs.nixlore.dev>
In-Reply-To: <322633@nixpkgs.nixlore.dev>
References: <322633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322633#issuecomment-2604965367
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Scandiravian,

thanks for offering. I am definitely available for doing code reviews and I'd be willing to help with maintenance once completed.

I am also interested in finishing the implementation (because I want it for my [pet project](https://host-shell.tech)), but that's far from the top of my priorities, right now, though I am available for consulting if your org would like to put it there.

Of course, contributed working hours are welcome with NixOS. I could see myself providing some guidance on top of just reviews, if you want to go that route, depending on how much is needed.

As to what's missing (not necessarily blocking):

- [sandboxing](https://support.getgrist.com/self-managed/#how-do-i-sandbox-documents): AFAICT that's the most severe blocker for getting this in
- A NixOS module
- Tests
- An updateScript
- Nginx integration
- Database integration
- ... probably more for production usage

Be aware of this parallel effort here: https://github.com/NixOS/nixpkgs/pull/305019, which seems to have resolved the first two issues already, from a quick glance. That seems to be a lot further ahead than my PR here, and I'd probably start with comparing and joining PRs.
