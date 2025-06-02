From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Mon, 02 Jun 2025 19:45:56 +0000
Message-ID: <399266.c2932211064@nixpkgs.nixlore.dev>
In-Reply-To: <399266@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#issuecomment-2932211064
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> radarr/sonarr won't make the user or group unless it's the default value:
> 
> It seems like this is pretty common behavior:

Exactly - If I override just the group, it will create the user and add it to the group I specify. This module will not do that - it will fail (because the `overseerr` user doesn't exist).
