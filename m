From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: switch to freerdp3
Date: Sun, 23 Mar 2025 22:06:27 +0000
Message-ID: <392525.c2746492808@nixpkgs.nixlore.dev>
In-Reply-To: <392525@nixpkgs.nixlore.dev>
References: <392525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392525#issuecomment-2746492808
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weston is also the last thing using freerdp 2, so after this we can probably drop the freerdp version 2 package and point an alias to freerdp3 (or, better, the other way round, have freerdp3 point to freerdp and rename the freerdp3 package to freerdp)
