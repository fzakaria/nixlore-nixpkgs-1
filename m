From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mastodon-streaming systemd unit templating
Date: Mon, 15 Apr 2024 21:13:47 +0000
Message-ID: <304368.c2057820077@nixpkgs.nixlore.dev>
In-Reply-To: <304368@nixpkgs.nixlore.dev>
References: <304368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304368#issuecomment-2057820077
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What kind of additional benefits would you draw from the template unit over the current solution

I separate all my web applications into their own virtual machines to provide security boundaries between them - in addition to my frontend webservers - so it's impossible for me to use a Unix socket for the streaming API (as the webserver requires a TCP connection for the reverse proxy).

Or to put it a different way: if you were given an entire datacenter rack of machines tomorrow - how would you separate the different components of Mastodon onto them? Because right now - everyone seems focused on deploying everything on a single box.
