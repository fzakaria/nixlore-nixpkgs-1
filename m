From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: deprecate networking.extraHosts
Date: Tue, 08 Jul 2025 08:53:11 +0000
Message-ID: <413925.c3047968186@nixpkgs.nixlore.dev>
In-Reply-To: <413925@nixpkgs.nixlore.dev>
References: <413925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413925#issuecomment-3047968186
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This kind of is "ready" for review except for the merge conflict part. 

Note that treewide migration to `networking.hosts` had to be reverted in https://github.com/NixOS/nixpkgs/pull/415085 as it was breaking tests.

You are more than welcome to redo that PR. I am not sure on how to move forward/fix that.
