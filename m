From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: musescore: none of the panels that dock appear when I try to toggle it (like Timeline, Mixer, etc)
Date: Sat, 05 Jul 2025 18:50:15 +0000
Message-ID: <343456.c3039675661@nixpkgs.nixlore.dev>
In-Reply-To: <343456@nixpkgs.nixlore.dev>
References: <343456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343456#issuecomment-3039675661
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey so the musescore team has made a lot of progress lately, and their upcoming release should include support for Qt 6.9 which is used on our distribution as well. See:

- https://github.com/orgs/musescore/projects/82

Since there were many issues with the last 4.5.2 release, I've decided to update musescore on our end to an unstable revision of upstream's source: 

- #422159

I think I will close this issue now, and please notify me in a new issue or in this one if you experience issues with the latest 4.5.2-unstable-2025-07-03 build available in Nixpkgs. Thanks for your reports ❤.
