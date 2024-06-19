From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Nextcloud with parameter "dbtableprefix"
Date: Wed, 19 Jun 2024 09:58:25 +0000
Message-ID: <320381.c2178271866@nixpkgs.nixlore.dev>
In-Reply-To: <320381@nixpkgs.nixlore.dev>
References: <320381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320381#issuecomment-2178271866
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/nextcloud/server/pull/21112, this doesn't seem supported anymore, I just forgot tot ake care of the deprecation, sorry!

#320983 deprecates this, from now on you'll get a warning when trying to do this.
