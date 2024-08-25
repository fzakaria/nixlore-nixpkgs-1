From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: add missing darwin dependencies
Date: Sun, 25 Aug 2024 01:39:52 +0000
Message-ID: <334243.c2308613104@nixpkgs.nixlore.dev>
In-Reply-To: <334243@nixpkgs.nixlore.dev>
References: <334243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334243#issuecomment-2308613104
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was hoping it was running `sw_vers --productVersion`, which just prints the version. I guess not. 😅

Yeah it would have been easier but apparently it doesn't
Tbh we could use even my output as only the major version it's checked, tho I need to test my output with this approach, if still needed I can test it tomorrow.
