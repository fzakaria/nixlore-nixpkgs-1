From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.5587 -> 1.7.5779
Date: Tue, 28 May 2024 14:13:44 +0000
Message-ID: <305509.c2135324569@nixpkgs.nixlore.dev>
In-Reply-To: <305509@nixpkgs.nixlore.dev>
References: <305509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305509#issuecomment-2135324569
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm waiting on what they decide to do on #309064 (which has the same exact problem).

Well, I have "solved" this by creating a local package for shaderc-patched:

https://github.com/NixOS/nixpkgs/pull/309064/files#diff-aa499aa02b2a9275f7acecef706009427927f911c3e39bc3de66655697501cb0R22-R23
