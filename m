From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] maintainers/scripts/activity: review management tool
Date: Tue, 10 Sep 2024 08:33:46 +0000
Message-ID: <340663.c2340018389@nixpkgs.nixlore.dev>
In-Reply-To: <340663@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663#issuecomment-2340018389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how much time I currently use on such topics.

If you would close all issues I was pinged in and never responded, we would probably close a 100 ones and a chunk of them would be: something Nvidia/prime not working. They are probably legit but most of them probably need to be taken upstream and I have no motivation to debug them. 

Also for PRs: I have probably 10 where I need to implement reviews but didn't get around yet. 

What I wanted in the past is, that I can get reminded about something in a week to merge or close it. A bit like manual stale bot.

Other than that I think the easiest to automate and most annoying tasks is in the linting area where people do the wrong patterns. nixf but for buildPythonPackage or missing meta, etc.
