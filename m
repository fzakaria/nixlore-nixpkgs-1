From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] furmark: add an icon
Date: Mon, 28 Oct 2024 13:39:53 +0000
Message-ID: <344948.c2441621218@nixpkgs.nixlore.dev>
In-Reply-To: <344948@nixpkgs.nixlore.dev>
References: <344948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344948#issuecomment-2441621218
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Um, is this actually a backport or did you fix the issue on 24.05 only?

If this issue exists on master aswell, the typical way to do this would be to fix it on master first and then backport the fix to stable. 

This is because stable will be effectively thrown away in a few months while any changes in master will continue to be in NixOS unstable and all future stable versions too. This is why master is the upstream and should be prioritised over any stable version.
