From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] lomiri.lomiri*: Init online accounts manager & settings plugin
Date: Thu, 19 Sep 2024 22:42:39 +0000
Message-ID: <340391.c2362325473@nixpkgs.nixlore.dev>
In-Reply-To: <340391@nixpkgs.nixlore.dev>
References: <340391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340391#issuecomment-2362325473
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more prodding, I *think* this just needs packages that actually provide accountsservice applications & services for the settings entry to provide account creation options. [`lomiri-sync-monitor` seems to be providing some](https://gitlab.com/ubports/development/core/lomiri-sync-monitor/-/tree/3a210f3de2dce8027093b7a05af64f7ed5df2a44/accounts/services), which show up when running the settings app in the [PDK](https://github.com/ubports/ubports-pdk).

![Bildschirmfoto_2024-09-20_00-29-04](https://github.com/user-attachments/assets/48de93c0-9631-441c-bbaa-56d4773a6eb7)

So I *think* this is fine as-is for now? And I'll give this another look when I get to the sync monitor (which has its own list of dependencies that need to be init'd first, sigh).
