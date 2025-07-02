From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nushellPlugins.*: refactor, add checks, mark some as broken
Date: Wed, 02 Jul 2025 14:16:56 +0000
Message-ID: <420675.c3028053689@nixpkgs.nixlore.dev>
In-Reply-To: <420675@nixpkgs.nixlore.dev>
References: <420675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420675#issuecomment-3028053689
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can set `dontVersionCheck`? I figured it was a good idea to have these things blow up in your face if something might be wrong, but if it doesn't work with your usecase, AFAIK you can turn off the checks I introduced manually. If you set `dontVersionCheck` you might want to introduce a test with `testers.testVersion` though. Or is your suggestion to move all of them to `testers.testVersion` (and split the package version on `-unstable-` and only use the first part for the check)?
