From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nginxModules.echo: 0.62 -> 0.63, nginxModules.lua: 0.10.22 -> 0.10.26
Date: Tue, 02 Jan 2024 16:04:10 +0000
Message-ID: <277450.c1874218676@nixpkgs.nixlore.dev>
In-Reply-To: <277450@nixpkgs.nixlore.dev>
References: <277450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277450#issuecomment-1874218676
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius What more do you need from the commit messages than the version changes? I see the version bump, the diff seems to clean some unneeded patches. I see similar commits all the time in nixpkgs.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions
This is what we write in our conventions: link to release notes. This is missing. Usually, maintainers are expected to share release notes, show they read release notes, took a note of what could go wrong and inform people accordingly. If no release notes are available, diff links are acceptable. Without such links, this review becomes annoying because I have to go look for it myself.

People can do this all the time in nixpkgs, I expect something different from someone to whom we asked multiple times to change their ways regarding this.

Yes, everyone can infer what happened from the cleanup, but the purpose of commit messages is to make everything clear to others, to include maximum amount of information to make things easier for people bisecting, people reviewing, people re-reading.

By not writing this information, you force everyone to re-derive it all the time, and sometimes it is not possible to infer it anymore.
