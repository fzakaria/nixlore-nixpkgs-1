From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shipwright: 8.0.6 -> 9.0.2, update darwin dependencies and use applyPatches, include git build details, fix dev builds
Date: Mon, 07 Apr 2025 20:23:29 +0000
Message-ID: <395867.c2784538747@nixpkgs.nixlore.dev>
In-Reply-To: <395867@nixpkgs.nixlore.dev>
References: <395867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395867#issuecomment-2784538747
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been running this build locally and noticed that the version information in the About section is missing (Settings -> General, right column). The official AppImage displays `Blair Alfa (9.0.0)` here.

I see some CMake stuff that tries to use git commands to pull branch/commit/tag info, but I'm not quite knowledgeable enough with CMake nor nixpkgs builds to know what's causing it. I thought I'd bring it to your attention in case it is something that you want to fix.
