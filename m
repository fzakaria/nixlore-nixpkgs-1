From: "javaes" <javaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: 1.10.1 -> 1.11.1
Date: Wed, 12 Jun 2024 17:58:36 +0000
Message-ID: <318854.c2163615167@nixpkgs.nixlore.dev>
In-Reply-To: <318854@nixpkgs.nixlore.dev>
References: <318854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318854#issuecomment-2163615167
X-GitHub-Login: javaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You wrote:
> 
> > Client now uses jellyfin-web provided by server.
> 
> The changelog says:
> 
> > This release switches Jellyfin Media Player to always use the external web client so that updates to jellyfin-web take effect immediately instead of when I get a chance to release the application.
> > Note: It is normal to have to log into your servers again after installing this update.
> 
> Correct me if I'm wrong, but the local jellyfin-media-player still needs access to a local jellyfin-web instance, right?

No, `jellyfin-web` is not required. The comment you quoted intends to say tat the `jellyfin-media-player` should not need to be updated each time `jellyfin-web` (the web frontend deployed on the server) receives an updated, instead `jellyfin-web` is  fetched directly from the server.

I tested the build by running the resulting binary locally and connecting to one of my jellyfin servers, it works as intended.
