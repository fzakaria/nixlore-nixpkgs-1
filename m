From: "fnune" <fnune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.koi: Fix changing theme and icons
Date: Sat, 28 Sep 2024 10:48:31 +0000
Message-ID: <344580.c2380600298@nixpkgs.nixlore.dev>
In-Reply-To: <344580@nixpkgs.nixlore.dev>
References: <344580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344580#issuecomment-2380600298
X-GitHub-Login: fnune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_EDIT: retracted this comment; see next comment https://github.com/NixOS/nixpkgs/pull/344580#issuecomment-2380601736_

With these patches, I'm not sure why but changing icons is slower and produces a pop-up notification shortly.

The previous patch changes icons just fine and does so immediately.

[Screencast_20240928_123939.webm](https://github.com/user-attachments/assets/30b7b559-297f-4345-bf34-a55624692db5)

_Above: without the patches on: immediate, shows no notification._

[Screencast_20240928_124059.webm](https://github.com/user-attachments/assets/0f617e41-09a7-4983-bec2-56d8bd4630c8)

_Above: with the patches on: much slower, shows a notification._

The patch fixes global theme switching, though, so :+1: on that part.

So: I would say undo the icon change patches and retain the global theme patches.
