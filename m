From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nano: add option defaultEditor to automatically set $EDITOR
Date: Thu, 14 Nov 2024 18:39:33 +0000
Message-ID: <330325.r2436926021@nixpkgs.nixlore.dev>
In-Reply-To: <330325@nixpkgs.nixlore.dev>
References: <330325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330325#pullrequestreview-2436926021
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I mean... you can just do `environment.sessionVariables.EDITOR = "nano";` just one line, if you are really worried about piece of mind.

I am not sure if it's worth adding "extra" and "redundant" code in nixpkgs.
