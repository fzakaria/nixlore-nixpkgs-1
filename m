From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add `system.build.toplevelFor.<system>`
Date: Wed, 16 Oct 2024 05:27:13 +0000
Message-ID: <347549.c2415763900@nixpkgs.nixlore.dev>
In-Reply-To: <347549@nixpkgs.nixlore.dev>
References: <347549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347549#issuecomment-2415763900
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got a chance to test this and it seems like that would definitely solve my current issue, although it would be nice if this was somehow attributes were available somewhere so that we could do all the normal Nix commands with it, even if it was slower/less efficient eval wise
