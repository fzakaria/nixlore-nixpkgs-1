From: "flacks" <flacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `citrix_workspace` "No value for (enableh264hwacceleration) satisfies all lockdown requirements"
Date: Wed, 01 Jan 2025 19:14:07 +0000
Message-ID: <366751.c2567116693@nixpkgs.nixlore.dev>
In-Reply-To: <366751@nixpkgs.nixlore.dev>
References: <366751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366751#issuecomment-2567116693
X-GitHub-Login: flacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Acknowledged - I'm not sure about your steps to reproduce though. For (a), I think this means you open Citrix Workspace, so downgrading from `24.08.0` to `24.05.0` makes sense. For (b) though, you're opening your company's Citrix Store with Firefox and trying to launch your machine instance, and you get the same error as the error you get when using Workspace `24.08.0`?

Maybe try using Chromium/Chrome to see if you get the same error?

Unfortunately, I am unable to reproduce this (and have never seen that type of error) and I have an almost identical graphical configuration as you linked to in Additional Context (graphics.nix), including an AMD graphics card (6900 XT).

I will try pushing the latest update to Citrix Workspace, please see if that works for you.
