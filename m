From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: Switch default implementation to broker
Date: Wed, 10 Apr 2024 03:16:37 +0000
Message-ID: <299812.c2046472102@nixpkgs.nixlore.dev>
In-Reply-To: <299812@nixpkgs.nixlore.dev>
References: <299812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299812#issuecomment-2046472102
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should guard this behind stateVersion? Upgrade will fail due to this. See issue above
