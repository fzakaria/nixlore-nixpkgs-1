From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellFull: 0.90.1 -> 0.91.0
Date: Wed, 06 Mar 2024 09:52:59 +0000
Message-ID: <293663.c1980484951@nixpkgs.nixlore.dev>
In-Reply-To: <293663@nixpkgs.nixlore.dev>
References: <293663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293663#issuecomment-1980484951
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey thank you for the PR !
On top of nushell itself there are three plugins which source depends on nushell and that need to be updated. Qiery, gstat and format if i remember correctly. Without the cargohash updated on them, ofborg will fail.
If you have a moment to do it, im happy to help merge the PR, otherwise ill have time to look at this during the weekend.

A separate PR just took care of this, will close this one.
