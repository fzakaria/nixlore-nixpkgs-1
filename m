From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Entire ente.io stack
Date: Mon, 08 Jul 2024 22:22:34 +0000
Message-ID: <292641.c2215450348@nixpkgs.nixlore.dev>
In-Reply-To: <292641@nixpkgs.nixlore.dev>
References: <292641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292641#issuecomment-2215450348
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing the work on this. I submitted https://github.com/NixOS/nixpkgs/pull/325659 for the server and will submit a module at some point (it runs, but is not cleaned up and tested enough for nixpkgs yet).

Would be super helpful, if someone can take a look at the web frontend and submit a separate package for it, I'm having trouble with yarn on that one, but this server can be used with the mobile (android, ios) clients as-is without the frontend dependency.
