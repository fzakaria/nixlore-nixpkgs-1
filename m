From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome-keyring: rewrite module and fix unlocking on GDM session login
Date: Sun, 02 Jun 2024 15:59:23 +0000
Message-ID: <315874.c2143911827@nixpkgs.nixlore.dev>
In-Reply-To: <315874@nixpkgs.nixlore.dev>
References: <315874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315874#issuecomment-2143911827
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wanted to look deeper into PAM this weekend but stuff got in the way. Finding someone who understands PAM and/or GDM for review would make this faster.

Sure but I am not sure who to tag, but probably @nbraud and @LeSuisse who were involved with the last PR to `nixos/pam` (#277626),

> Probably would want to run it in unstable for a bit to catch possible issues.

Sure.
