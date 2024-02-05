From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Mon, 05 Feb 2024 15:01:16 +0000
Message-ID: <285660.c1927200977@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#issuecomment-1927200977
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  However, the settings are not saved.

Alright, I'm going to try an alternative approach then, I'll bind mount read-write `/var/lib/pentablet/conf` from host to the buildFHSEnv environment and we'll see how it goes.

I'll add the `/var/lib/pentablet` file structure creation code to the nixos module as you suggested (sort of)
