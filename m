From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 24.05 creates a new letsencrypt account and breaks CAA
Date: Mon, 03 Jun 2024 07:56:09 +0000
Message-ID: <316608.c2144518639@nixpkgs.nixlore.dev>
In-Reply-To: <316608@nixpkgs.nixlore.dev>
References: <316608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316608#issuecomment-2144518639
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can keep the current method, but if the correct accounts directory doesn't exist, check if one exists under the old hash and move it?

~~One thing I'm unclear about: only the account hash should've changed, I believe? So why is it renewing all domains as well? Is there a link between domains and account ID somewhere, I'm not seeing?~~ (EDIT: looks like server is part of the `certDir` hash as well, my bad.)
