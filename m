From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Wed, 03 Jan 2024 14:48:13 +0000
Message-ID: <278108.c1875490823@nixpkgs.nixlore.dev>
In-Reply-To: <278108@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#issuecomment-1875490823
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Besides the too often `finalAttrs.pname` usage which I think is wrong

Yes, I made a mistake for that in `mainProgram`; it should be static there. Ref: https://github.com/NixOS/nixpkgs/pull/275550
