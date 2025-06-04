From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] miniaudio: export miniaudio header
Date: Wed, 04 Jun 2025 00:34:15 +0000
Message-ID: <411069.c2937871668@nixpkgs.nixlore.dev>
In-Reply-To: <411069@nixpkgs.nixlore.dev>
References: <411069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411069#issuecomment-2937871668
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't squash commits of multiple packages unless there is an obvious reason to combine them :slightly_smiling_face:

I'm not going to object to this getting merged as is (although whoever checks this with merge permissions still might) but for the future please familiarize yourself with interactive rebase for editing a series of commits. (either by stepping through history and amending commits as you go or by making temporary commits for separate changes and using interactive rebase to "fixup" them into the commits where they actually belong)
