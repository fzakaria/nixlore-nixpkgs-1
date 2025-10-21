From: "JU12000" <JU12000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam, xivlauncher: Time in game for FFXIV (XIVLauncher) and FFXI (steam) is incorrectly reported
Date: Tue, 21 Oct 2025 00:08:14 +0000
Message-ID: <279893.c3424192517@nixpkgs.nixlore.dev>
In-Reply-To: <279893@nixpkgs.nixlore.dev>
References: <279893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279893#issuecomment-3424192517
X-GitHub-Login: JU12000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue also affects Godot, both when it's running natively, and when you force a Proton version to run it so it seems like it's not just specifically a Proton issue.

Same as the other replies, unsetting the TZ variable seems to fix the problem.

Can anyone confirm if this is NixOS specific or a Linux issue? I was debating opening an issue with Valve but if it's NixOS specific seems like we should open a PR to fix it here.
