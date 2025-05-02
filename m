From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] redis: 7.2.7 -> 7.4.2
Date: Fri, 02 May 2025 16:38:53 +0000
Message-ID: <399462.c2847653178@nixpkgs.nixlore.dev>
In-Reply-To: <399462@nixpkgs.nixlore.dev>
References: <399462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399462#issuecomment-2847653178
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In https://github.com/redis/redis/pull/13997, "your choice of [RSAL/SSPL/AGPLv3]" is constantly mentioned. However, in [licenses.nix](https://github.com/NixOS/nixpkgs/blob/00afadaba4cf0842c41997cabe75e3b04e232657/lib/licenses.nix#L1201-L1209) it is said that SSPL is just an unfree variant of AGPL

I agree with this: AGPL is considered to be open-source (and apart from the discrimination thing, SSPL's added clause leaves up too much legal uncertainty). So, fine by me to keep Redis and upgrade to 8.0.
