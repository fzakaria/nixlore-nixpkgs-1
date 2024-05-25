From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs-tools: 1.7.0 -> 1.7.0-unstable-2024-05-09
Date: Sat, 25 May 2024 12:18:26 +0000
Message-ID: <313424.c2131236782@nixpkgs.nixlore.dev>
In-Reply-To: <313424@nixpkgs.nixlore.dev>
References: <313424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313424#issuecomment-2131236782
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure which commit specifically fixes that. 

Also commits like these fix a bug that throws error messages at boot involving scanning other non-bcachefs filesystems.
![Screenshot_20240525-174351_Chrome](https://github.com/NixOS/nixpkgs/assets/50095635/5eab34b3-691d-4fe7-a47f-53e391134d7f)


I have reviewed the changelog and the changes are pretty harmless bug fixes, also daily driving this as we speak. 

24.05 release is around the corner, I don't think we should ship a broken bcachefs-tools with that. That's why I decided to move to to a unstable commit which does not have any substantial changes.

Honestly, I wish that there was a point release to upgrade to. But there is not, so...
