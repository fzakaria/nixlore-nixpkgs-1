From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beatsabermodmanager: 0.0.5 -> 0.0.7
Date: Tue, 12 Nov 2024 16:22:05 +0000
Message-ID: <339370.c2470975498@nixpkgs.nixlore.dev>
In-Reply-To: <339370@nixpkgs.nixlore.dev>
References: <339370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339370#issuecomment-2470975498
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ImUrX Hey  I noticed the source files for the tagged version of the package hasn't been updated but the prepacked binaries have (see screenshot below)... I think it may be for the best to target against the git source instead of the tagged releases since there's been [a couple of commits made that fixed the application version's number](https://github.com/affederaffe/BeatSaberModManager/compare/v0.0.6...main). Additionally, there's actually a [pretty major bug](https://github.com/affederaffe/BeatSaberModManager/issues/39) right now that I found that the manager isn't saving the mods 😓

![image](https://github.com/user-attachments/assets/5416d47e-1d23-4707-9b77-a67752689892)
