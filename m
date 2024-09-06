From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] dotnet: add override mechanism for nuget packages
Date: Fri, 06 Sep 2024 18:47:17 +0000
Message-ID: <339953.rc1747574525@nixpkgs.nixlore.dev>
In-Reply-To: <339953.rc1747496713@nixpkgs.nixlore.dev>
References: <339953@nixpkgs.nixlore.dev> <339953.rc1747496713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339953#discussion_r1747574525
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dotnet.section.md b/doc/languages-frameworks/dotnet.section.md

Hm.. If the plan is to eventually replace the old `fetchNuGet` attr with this function, maybe we could add a deprecation warning to the old one and name this one `fetchNuGetUnstable` for now?

The deprecation warning could be added later I guess, if it's out of scope for this PR or we just want to incubate the new function for a while before advertising it.

EDIT: I guess we'd want to incubate, then at a later date add the new function to the docs and add a deprecation warning to the old one simultaneously?
