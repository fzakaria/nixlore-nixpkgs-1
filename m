From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add locations."name".uwsgiPass option and use it
Date: Mon, 23 Dec 2024 23:27:35 +0000
Message-ID: <346776.c2560426338@nixpkgs.nixlore.dev>
In-Reply-To: <346776@nixpkgs.nixlore.dev>
References: <346776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346776#issuecomment-2560426338
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By adding all uwsgi params by hand with

yeah those are the nginx defaults:
https://github.com/nginx/nginx/blob/master/conf/uwsgi_params

> at a higher level and the uwsgi_param directives at the lower level completely overwrite that.

super stupid behaviour by nginx, but, you can do the `include` whenever `uwsgi_pass` is used?
