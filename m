From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Mon, 02 Jun 2025 17:45:59 +0000
Message-ID: <399266.c2931768821@nixpkgs.nixlore.dev>
In-Reply-To: <399266@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#issuecomment-2931768821
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm used to modules creating the user/group for me, at least if it's the default one, I think most modules do that.

I often override just the group, and the modules create the user for me (and add it to the group).

Not sure if this is a documented convention, but do you think it'd be a good idea to do that here?

Otherwise, both the package and module work for me on x86-linux
