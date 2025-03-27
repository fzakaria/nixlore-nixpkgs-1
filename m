From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ecoflow-exporter: init at 1.4.0
Date: Thu, 27 Mar 2025 20:37:37 +0000
Message-ID: <390594.c2759421096@nixpkgs.nixlore.dev>
In-Reply-To: <390594@nixpkgs.nixlore.dev>
References: <390594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390594#issuecomment-2759421096
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to add `versionCheckHook` ?

I checked the possibility already.

In this case, I'm not the upstream repo owner (and not yet contributor).

At this point point the exporter its a classic golang devops backend
service application - and has not even a commandline option parser
and reads its config pure from env. 

I'm consider adding this for my own interactive command line applications,
but im not sure if this (and similar projects) are comfortable with adding
interactive shell parser (adding dependencies, size, attack surface).
