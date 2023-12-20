From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: declare all state locations
Date: Wed, 20 Dec 2023 22:19:41 +0000
Message-ID: <273972.c1865219705@nixpkgs.nixlore.dev>
In-Reply-To: <273972@nixpkgs.nixlore.dev>
References: <273972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273972#issuecomment-1865219705
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about we do this the other way around? Configure applications to use certain state directory like `/volumes/postgres` whenever possible

this would allow users to easily find data directories and configure mountpoints/snapshotting and since its a custom path - it would allow us to easily find other state locations which are not properly configured

Not sure if there is much point in doing so, just a thought
