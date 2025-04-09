From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.matplotlib: remove unused dependencies
Date: Wed, 09 Apr 2025 05:06:16 +0000
Message-ID: <397240.c2788292523@nixpkgs.nixlore.dev>
In-Reply-To: <397240@nixpkgs.nixlore.dev>
References: <397240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397240#issuecomment-2788292523
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The gs executable already isn't available cause ghostscript isn't propagated. The tk stuff only relies on tkinter and not on native libraries.

This is surprising to me, I've never needed to add `ghostscript` manually. If this does not disable Tk by default, then the change should be good.
