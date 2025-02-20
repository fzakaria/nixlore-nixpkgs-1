From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-bin: copy over fixes from electron-source, remove no longer needed version conditionals
Date: Thu, 20 Feb 2025 18:12:07 +0000
Message-ID: <383706.c2672298118@nixpkgs.nixlore.dev>
In-Reply-To: <383706@nixpkgs.nixlore.dev>
References: <383706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383706#issuecomment-2672298118
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

coming from this comment: https://github.com/NixOS/nixpkgs/issues/380429#issuecomment-2672212315

This doesnt seem to fix my issue. For me when i try to screenshare i get the vesktop popup at the same time as the KDE Portal, and the vesktop thing just defaults to something without me even using the portal yet.

Meaning as an example, i click the button to start a screenshare, it comes up with the quality options and "Steam" as a window selected, at the same time i get the desktop portal that asks me for the source i want to share, and when i select a source, no matter if the one preselected or not, the portal crashes and thats it.

Current NixOS unstable vesktop and the vesktop from this PR behave the exact same way.
