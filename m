From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: improve local peer authentication with default map
Date: Sat, 10 May 2025 08:54:37 +0000
Message-ID: <404315.c2868656736@nixpkgs.nixlore.dev>
In-Reply-To: <404315@nixpkgs.nixlore.dev>
References: <404315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404315#issuecomment-2868656736
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> WDYT about doing this more structued way in a second step, after branch-off, too? I'd like to have a bit more room to get the design of those options right, also considering how to proceed with ensureUsers in the future etc.

Ah damn it, I knew I forgot about something in my previosu comment!
Yes, please. No need to rush on this.

> If you agree with that, what kind of documentation do you think we need for the current change in this PR?

Given that some of the findings were more or less discovered while discussing this change, I think the recommendation on how to write hba rules with maps (i.e. restrict by user not by dbname) should absolutely go into the manual.

Perhaps even a short sentence into the release notes?

EDIT: I hope I'll get to some more testing this afternoon. Gotta do some thesis writing first, deadline is approaching ;)
