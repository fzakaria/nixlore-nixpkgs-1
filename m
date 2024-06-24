From: "Mimoza" <Mimoza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Nextcloud with parameter "dbtableprefix"
Date: Mon, 24 Jun 2024 08:57:36 +0000
Message-ID: <320381.c2185971144@nixpkgs.nixlore.dev>
In-Reply-To: <320381@nixpkgs.nixlore.dev>
References: <320381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320381#issuecomment-2185971144
X-GitHub-Login: Mimoza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a different prefix than the default ("nc_" VS "oc_"), so I'll test with `services.nextcloud.settings.dbtableprefix = "your_prefix_";`
At worst, I'll export/import data of each app  through their interface, hoping it's possible and goes well.
