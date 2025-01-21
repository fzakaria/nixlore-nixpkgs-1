From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Tue, 21 Jan 2025 03:50:55 +0000
Message-ID: <374647.c2603602170@nixpkgs.nixlore.dev>
In-Reply-To: <374647@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#issuecomment-2603602170
X-GitHub-Login: thomaseizinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * **firezone-server-api: init at unstable-2025-01-19**
> * **firezone-server-domain: init at unstable-2025-01-19**
> * **firezone-server-web: init at unstable-2025-01-19**

We refer to these component as the "portal" and the "control plane (api)". Those are also the terms we use in our KB: https://www.firezone.dev/kb/architecture/core-components

Might be worth sticking to the same terminology here :)
