From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] saga: 9.3.2 -> 9.5.1
Date: Fri, 04 Oct 2024 17:55:29 +0000
Message-ID: <343504.c2394281275@nixpkgs.nixlore.dev>
In-Reply-To: <343504@nixpkgs.nixlore.dev>
References: <343504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343504#issuecomment-2394281275
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wrapGAppsHook3` was missing, causing crashes about gsettings schemas not found. I've added a commit fixing that. This is ready now.
