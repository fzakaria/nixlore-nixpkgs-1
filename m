From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: 0.4.1 -> 0.6.1
Date: Thu, 05 Sep 2024 23:08:59 +0000
Message-ID: <331150.c2332839903@nixpkgs.nixlore.dev>
In-Reply-To: <331150@nixpkgs.nixlore.dev>
References: <331150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331150#issuecomment-2332839903
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Expect that to be the case most/every update. Database schema is not stable and migrations are not yet present.
> 
> I can't guarantee when exactly, but current plans are to have migrations by the end of the year. Worst case scenario, early next year.

I appreciate this may not be a priority, but would it be possible to detect an outdated config exists and simply ask users to remove it?

An unhanded exception isn't exactly user friendly :wink: 

Perhaps this is something we can even do on our end in the wrapper script?
