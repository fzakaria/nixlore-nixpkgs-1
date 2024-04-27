From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus does not respect /etc/sub*id
Date: Sat, 27 Apr 2024 14:05:48 +0000
Message-ID: <289127.c2080740016@nixpkgs.nixlore.dev>
In-Reply-To: <289127@nixpkgs.nixlore.dev>
References: <289127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289127#issuecomment-2080740016
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed errors around `newuidmap` missing, which could be related to this issue. Added in https://github.com/NixOS/nixpkgs/pull/307218
