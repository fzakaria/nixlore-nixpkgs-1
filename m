From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exo: init at
Date: Fri, 04 Oct 2024 04:52:29 +0000
Message-ID: <345352.c2392818438@nixpkgs.nixlore.dev>
In-Reply-To: <345352@nixpkgs.nixlore.dev>
References: <345352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345352#issuecomment-2392818438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The with that merges the two packagesets in line 83 should be dropped and either be replaced with two withs or better each xfce package is prefixed with xfce.
