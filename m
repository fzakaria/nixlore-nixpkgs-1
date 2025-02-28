From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: forgejo: changing `stateDir` makes service unable to start
Date: Fri, 28 Feb 2025 00:12:18 +0000
Message-ID: <385595.c2689394928@nixpkgs.nixlore.dev>
In-Reply-To: <385595@nixpkgs.nixlore.dev>
References: <385595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385595#issuecomment-2689394928
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stateDir` has a number of uses in the module. It would be helpful to know where it's failing, especially if it's in the systemd use, as it could be a wider fix. I'd be happy to review a PR.
