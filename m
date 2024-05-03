From: "quexten" <quexten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/goldwarden: init, goldwarden: package GUI
Date: Fri, 03 May 2024 20:24:19 +0000
Message-ID: <293117.c2093713272@nixpkgs.nixlore.dev>
In-Reply-To: <293117@nixpkgs.nixlore.dev>
References: <293117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293117#issuecomment-2093713272
X-GitHub-Login: quexten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Goldwarden is sometimes a bit brittle and fails for no apparent reason. Also we would need a running vaultwarden and probably create some entries in it which is a bit more involved.

@SuperSandro2000 

On the GUI side, https://github.com/quexten/goldwarden/pull/191 should fix a lot of the issues regarding stability. The daemon still needs some work, if you do encounter further issues please try to report them though, so they can be fixed :)
