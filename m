From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: xp-pen-tablet
Date: Mon, 07 Oct 2024 16:17:10 +0000
Message-ID: <347116.c2397363332@nixpkgs.nixlore.dev>
In-Reply-To: <347116@nixpkgs.nixlore.dev>
References: <347116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347116#issuecomment-2397363332
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw that we currently have xp-pen-deco, the legacy driver, and xp-pen-g430-driver, the driver for the star series of tablets, but we don't really have modern tablet drivers. I figure you can just reuse the framework of one of those older packages with the details (name, version, etc.) and the source url. But I feel I am not informed enough on nix to attempt do so myself.

edit: clarity
