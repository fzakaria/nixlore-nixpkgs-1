From: "voronind-com" <voronind-com@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: init
Date: Thu, 10 Oct 2024 23:27:36 +0000
Message-ID: <347805.c2406219357@nixpkgs.nixlore.dev>
In-Reply-To: <347805@nixpkgs.nixlore.dev>
References: <347805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347805#issuecomment-2406219357
X-GitHub-Login: voronind-com
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The type issue is still there, no?

I've replied to you and saw no response. The type is supposed to be like that because you have to specify parameters, and they can't have a default value. The reason is described in the option description for user.

This means if you enable this module, you also have to fill out the params. I saw such requirements before in NixOS.

Or should I use assertions instead? To check that the list is not empty.
