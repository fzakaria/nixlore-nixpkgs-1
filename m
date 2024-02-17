From: "asonix" <asonix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pict-rs: 0.4.7 -> 0.5.0
Date: Sat, 17 Feb 2024 17:16:08 +0000
Message-ID: <280221.c1950260326@nixpkgs.nixlore.dev>
In-Reply-To: <280221@nixpkgs.nixlore.dev>
References: <280221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280221#issuecomment-1950260326
X-GitHub-Login: asonix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that pict-rs is now 0.5 in nixpkgs (i'm the pict-rs developer)

to be consistent I think there should still be a pict-rs 0.4 package, just like there exists a pict-rs 0.3 package. pict-rs only maintains a migration path from the previous version, so 0.3 can migrate to 0.4, and 0.4 can migrate to 0.5, but 0.3 can't migrate directly to 0.5. Providing only 0.3 and 0.5 without an 0.4 option will strand users on 0.3 if they haven't yet upgraded.
