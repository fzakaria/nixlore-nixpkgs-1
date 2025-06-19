From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackmagic-desktop-video: 14.4.1 -> 15.0, add updateScript
Date: Thu, 19 Jun 2025 13:51:53 +0000
Message-ID: <418135.c2988184184@nixpkgs.nixlore.dev>
In-Reply-To: <418135@nixpkgs.nixlore.dev>
References: <418135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418135#issuecomment-2988184184
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acid-bong Thanks for pointing out the `finalAttrs` issue, an earlier version of the update script needed the current version, and it caused issues with `finalAttrs`. Just forgot to revert it :p
