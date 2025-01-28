From: "Mephist0phel3s" <Mephist0phel3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Added new Game pkg for War Thunder, an MMO tank/plane/warship simulator with a native linux client.
Date: Tue, 28 Jan 2025 17:07:21 +0000
Message-ID: <372991.c2619587695@nixpkgs.nixlore.dev>
In-Reply-To: <372991@nixpkgs.nixlore.dev>
References: <372991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372991#issuecomment-2619587695
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any updates on this? I also found this @Mephist0phel3s

I found some bugs when the game updates, the launcher itself just gets written to the users home directory and executed there, im working on a way to make it so the launcher doesnt need to update itself every time the game runs after a launcher patch has been sent out.

Also need to fix some other things as well and institute some checks to verify data integrity as sometimes the launcher likes to hang if internet is slow. Leave this marked as a draft for the moment, when i get this all worked out ill squash the commits and condense a single commit explaining the changes.
