From: "giomf" <giomf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-cli: init at 0.10.7
Date: Fri, 24 Jan 2025 16:20:15 +0000
Message-ID: <373754.c2612910588@nixpkgs.nixlore.dev>
In-Reply-To: <373754@nixpkgs.nixlore.dev>
References: <373754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373754#issuecomment-2612910588
X-GitHub-Login: giomf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  When stalwart updates, and the hashes are not updated then this will break.

Yes you are right.
Will the command `nixpkgs-review rev HEAD` on a PR of stalwart-mail indicate that this package has to be updated? Or how can we prevent this situation?
