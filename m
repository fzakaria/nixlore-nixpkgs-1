From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use dbus broker per default
Date: Wed, 03 Apr 2024 20:20:05 +0000
Message-ID: <299476.c2035507514@nixpkgs.nixlore.dev>
In-Reply-To: <299476@nixpkgs.nixlore.dev>
References: <299476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299476#issuecomment-2035507514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As already wrote before, I don't think the maintenance situation is a blocker for this. We have many way more critical packages which are far less maintained and I also don't think that the package requires lots of maintenance and since other distros are also using it, we are not alone with the decision.

apparmor support is not very widespread in NixOS and I am not even sure if dbus had it enabled before, so I don't think that is a blocker either.

A blocker for me would be for example if there are major DEs which do not work with dbus-broker which I am not aware of any.
