From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 3.34.3 -> 3.36.0
Date: Sat, 24 Feb 2024 10:56:53 +0000
Message-ID: <290935.c1962327594@nixpkgs.nixlore.dev>
In-Reply-To: <290935@nixpkgs.nixlore.dev>
References: <290935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290935#issuecomment-1962327594
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it ok to merge still?

Yes, I think it is still good to be merged. Warnings are coming from plugins - processing (the core one) and in my case from OSM plugin which I have installed. Disabling those plugins will stop them to occur.
