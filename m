From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] karabiner-elements: 14.13.0 -> 15.0.0, refactor and cleanup
Date: Tue, 20 Aug 2024 14:25:19 +0000
Message-ID: <335700.c2298996150@nixpkgs.nixlore.dev>
In-Reply-To: <335700@nixpkgs.nixlore.dev>
References: <335700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335700#issuecomment-2298996150
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree with Atemu on this one. The formatting part is pretty harmless (just some nixfmt and minor changes), but the update itself has breaking changes (big ones at that) making it not eligible for backport. 

https://github.com/pqrs-org/Karabiner-Elements/releases/tag/v15.0.0
