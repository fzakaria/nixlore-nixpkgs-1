From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: enable serving of media files by default
Date: Mon, 22 Jul 2024 09:17:19 +0000
Message-ID: <323604.c2242482173@nixpkgs.nixlore.dev>
In-Reply-To: <323604@nixpkgs.nixlore.dev>
References: <323604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323604#issuecomment-2242482173
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, I've been relunctant to turn this setting on due to the following warning in [its documentation](https://docs.tandoor.dev/system/configuration/#gunicorn-media):

> Basically everyone recommends not doing this. Please use [a webserver] to handle media file serving.
