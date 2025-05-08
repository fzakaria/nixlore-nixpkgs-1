From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrypted: init at 0.139.0
Date: Thu, 08 May 2025 15:34:29 +0000
Message-ID: <404971.c2863479481@nixpkgs.nixlore.dev>
In-Reply-To: <404971@nixpkgs.nixlore.dev>
References: <404971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404971#issuecomment-2863479481
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory, the python dependencies will get taken care of by upstream: https://github.com/bjia56/portable-python/pull/125 that gets merged, python 3.9 can be automatically pulled by Scrypted and such a python should work on NixOS too. No need to vendor an old Python in a NixOS module here.
