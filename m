From: "mhemeryck" <mhemeryck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Fri, 20 Jun 2025 07:12:01 +0000
Message-ID: <417630.c2990075292@nixpkgs.nixlore.dev>
In-Reply-To: <417630@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#issuecomment-2990075292
X-GitHub-Login: mhemeryck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since consensus seemed to be to build from source with the patch (and since @dtomvan pretty much did all the work), I did switch to that version.

I did have to do some further tweaks, like [generate the `deps.json` file](https://britter.dev/blog/2025/01/02/gradle-nix/) and also the hash for the patch was somehow not compatible (so I just bluntly replaced it with whatever the build told me it'd be).

In that sense, I'm not completely sure what I did -- but I tend to have this feeling for anything nix-related at the moment still 😅 

If this is OK, I will squash / recommit and it's ready for final review (?)
