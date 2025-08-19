From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc/immich: init
Date: Tue, 19 Aug 2025 21:18:59 +0000
Message-ID: <344300.c3202270563@nixpkgs.nixlore.dev>
In-Reply-To: <344300@nixpkgs.nixlore.dev>
References: <344300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344300#issuecomment-3202270563
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the `immich-admin change-media-location` command (see [1.136.0 release notes](https://github.com/immich-app/immich/releases/tag/v1.136.0)) can be used for this instead of messing with the database now. We should definitely recommend it if it works for this use-case (haven't tested).
