From: "jech" <jech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Galene: pleae don't require a cert
Date: Fri, 13 Jun 2025 19:21:03 +0000
Message-ID: <356170.c2971407999@nixpkgs.nixlore.dev>
In-Reply-To: <356170@nixpkgs.nixlore.dev>
References: <356170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356170#issuecomment-2971407999
X-GitHub-Login: jech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right.

Because it's impossible to use over HTTP, Galene supports running over TLS with a self-signed certificate.  If no certificate is provided, Galene will automatically generate an in-memory certificate when it's started, and will use it for communication with clients.

Your packaging neuters this functionality, which I happen to think is important.  Please fix your packaging so that it does not disable this feature.
