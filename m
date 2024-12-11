From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations."name".uwsgiPass option and use it
Date: Wed, 11 Dec 2024 00:08:32 +0000
Message-ID: <346776.c2533271633@nixpkgs.nixlore.dev>
In-Reply-To: <346776@nixpkgs.nixlore.dev>
References: <346776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346776#issuecomment-2533271633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I fixed a typo in ``HTTP_X_REAL-IP``, some missing ``;``, we close connections like we do for the normal proxy pass (inspired by the searx docs which pass through close for bot detection but I don't think we want to do that) and loaded ``conf/uwsgi_params`` everywhere we load the recommend values.
