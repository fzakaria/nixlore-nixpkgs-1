From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: Fix GameMode not being detected
Date: Fri, 29 Mar 2024 02:41:43 +0000
Message-ID: <299304.c2026511827@nixpkgs.nixlore.dev>
In-Reply-To: <299304@nixpkgs.nixlore.dev>
References: <299304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299304#issuecomment-2026511827
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for dependencies, IMO making this dependency optional with a useGamemode argument to the derivation seems appropriate.
