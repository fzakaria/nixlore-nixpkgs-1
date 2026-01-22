From: "timoschirmer" <timoschirmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Thu, 22 Jan 2026 07:53:47 +0000
Message-ID: <354032.c3783029567@nixpkgs.nixlore.dev>
In-Reply-To: <354032@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#issuecomment-3783029567
X-GitHub-Login: timoschirmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RafaelKr Actually an update on this, I was just looking through the docs and it appears that group syncing is available on the self hosted version now. Not sure which release added that, though I'd guess 0.63.0 (when configuring IDPs via the dashboard was added). I'm not sure about the multi-user situation yet though, I'll have to check out the new version and see how it works out.

I've been using netbird for around one and a half years now and group sync was already available when I started so definitely not a new thing. I'm not sure whether I understand you multi-user needs correctly but maybe single-account-mode is what you want: https://docs.netbird.io/selfhosted/selfhosted-guide#step-4-disable-single-account-mode-optional
All users are under one "account". They still have their separate logins, but all clients are connected in the same network.
