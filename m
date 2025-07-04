From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: update a few defaults
Date: Fri, 04 Jul 2025 01:52:36 +0000
Message-ID: <369242.c3034174050@nixpkgs.nixlore.dev>
In-Reply-To: <369242@nixpkgs.nixlore.dev>
References: <369242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369242#issuecomment-3034174050
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, it's been a while but I hit this as upgrading from 24.12 to 25.05 -- for now it's easy enough to explicitly set sqlite, but I'd be happy to use postgres instead as there's already one running...

How would one go about migrating the db? If nextcloud has a db-agnostic export/import feature perhaps starts as sqlite, dump it all, restart as postgres, import?
If there's any sane way of doing it I think that it should be added to release notes (possibly just as a link to upstream's export feature if the above exists)

Thanks
