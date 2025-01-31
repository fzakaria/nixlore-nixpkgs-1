From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Fri, 31 Jan 2025 16:57:00 +0000
Message-ID: <372170.c2627807864@nixpkgs.nixlore.dev>
In-Reply-To: <372170@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#issuecomment-2627807864
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nah, in RFC78 I was trying to drop the module system completely from the low level, not change it, and got enough pushback on that to decide this strategy is not worth the fight. The proposed solution required doing something complicated with the module system instead, and left it on the low level. Which is fair, but aligned badly with my motivation, turns out.

In your guideline proposal, if I take the last part and cut it to
```
settingsGroups.<file>.<setting>
settingsFiles.<file>.<setting>
```
is it actually bad that the file name is always listed?

On the good side, it highlights the fact that this is RFC42 config-file-associated settings.
