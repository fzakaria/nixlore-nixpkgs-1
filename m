From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incus does not respect /etc/sub*id
Date: Mon, 29 Apr 2024 20:43:14 +0000
Message-ID: <289127.c2083628410@nixpkgs.nixlore.dev>
In-Reply-To: <289127@nixpkgs.nixlore.dev>
References: <289127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289127#issuecomment-2083628410
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I can confirm #307218 does in fact improve Incus's handling of the id ranges. Since it caused my containers to fail to start as I was missing a range I had manually added to instances.
