From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: 5.5.22 -> 5.5.23
Date: Sun, 12 May 2024 20:35:38 +0000
Message-ID: <311144.c2106367502@nixpkgs.nixlore.dev>
In-Reply-To: <311144@nixpkgs.nixlore.dev>
References: <311144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311144#issuecomment-2106367502
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, interesting. Since mkpasswd is also updated as it is part of the whois source, mailutils is rebuild which emacs depends on. Most of the rebuilds are emacs plugins. :face_with_spiral_eyes:
