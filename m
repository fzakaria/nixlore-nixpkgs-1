From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bustle: 0.9.2 -> 0.10.0
Date: Wed, 06 Nov 2024 16:52:33 +0000
Message-ID: <353974.c2460298563@nixpkgs.nixlore.dev>
In-Reply-To: <353974@nixpkgs.nixlore.dev>
References: <353974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353974#issuecomment-2460298563
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The interface between dbus-monitor and dbus should be an internal interface, so there is no stability guarantee. We should rely on the dbus-monitor that comes with the system with dbus enabled.
