From: "vale981" <vale981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 1.123.0 -> 1.124.2
Date: Fri, 17 Jan 2025 22:29:16 +0000
Message-ID: <371942.c2599315976@nixpkgs.nixlore.dev>
In-Reply-To: <371942@nixpkgs.nixlore.dev>
References: <371942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371942#issuecomment-2599315976
X-GitHub-Login: vale981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might have messed up on my end. Let me double check.
EDIT: I've messed up indeed. Sorry for the noise...

the culprit seems to be https://github.com/immich-app/immich/blob/d5a9294eebcf303b63e585b4b668687f3146b471/server/package-lock.json#L11131
