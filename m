From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gamemode: use listsAsDuplicateKeys for settings
Date: Wed, 02 Oct 2024 12:01:30 +0000
Message-ID: <345121.c2388468431@nixpkgs.nixlore.dev>
In-Reply-To: <345121@nixpkgs.nixlore.dev>
References: <345121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345121#issuecomment-2388468431
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused why you think that. It'd be the custom option's entire purpose to facilitate making multiple commands/scripts run after another in a well-defined manner.

I described what I thought of earlier but perhaps going into detail a little couldn't hurt, so I created a draft here to show you what I mean:

https://github.com/NixOS/nixpkgs/pull/345916
