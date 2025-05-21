From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanidm: server wants to write to /var/lib/kanidm/kanidm.db.klock which is mounted read-only
Date: Wed, 21 May 2025 07:00:29 +0000
Message-ID: <312012.c2896824132@nixpkgs.nixlore.dev>
In-Reply-To: <312012@nixpkgs.nixlore.dev>
References: <312012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312012#issuecomment-2896824132
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think #409310 should fix this (finally got around to try it out), it doesn’t bind the directory of the certs anymore but the files directly.
