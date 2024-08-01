From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cobang: add support for aarch64-linux
Date: Thu, 01 Aug 2024 12:39:27 +0000
Message-ID: <326368.rc1700070856@nixpkgs.nixlore.dev>
In-Reply-To: <326368.rc1675611347@nixpkgs.nixlore.dev>
References: <326368@nixpkgs.nixlore.dev> <326368.rc1675611347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326368#discussion_r1700070856
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cobang/default.nix b/pkgs/applications/misc/cobang/default.nix
> @@ -99,6 +99,6 @@ buildPythonApplication rec {
>      license = licenses.gpl3Only;
>      maintainers = [ ];

> @superherointj I am trying my best to respect the project, I read the document about how to add oneself as a maintainer, but there is a lot left out, like what the subject of the pull request should be. Maybe it was written somewhere else, but when I did not find it.

**Familiarity**. You cannot guess right what you don't know. But yes, documentation could be better, but realize, different people are at different level at different matters, so there isn't a documentation that fits everyone needs, there is a lot of documentation already, things are just too broad. Some know git or GitHub well, others don't... Most conventions are straightforward. If you want to change something, open a PR, reviewers will debate it [but is a tiring process].

In truth, everything sucks, proposing code sucks, reviewing sucks, committing sucks even more. Having to own shit sucks. Unpaid work sucks. :-)

I ask myself everyday why I'm still doing this. Idk. I honestly don't know. =]

If a problem arise, we'll figure out a solution. Don't worry.
