From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: 3.4.1 -> 3.5.0
Date: Wed, 19 Mar 2025 22:07:55 +0000
Message-ID: <390559.c2738282993@nixpkgs.nixlore.dev>
In-Reply-To: <390559@nixpkgs.nixlore.dev>
References: <390559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390559#issuecomment-2738282993
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like

- radicale was updated to `>= 3.5.0`.  The default authentication type of `none` was changed to `denyall`,  Configuration of `services.radicale.settings.auth.type` is now required to access the server. [Release Notes](https://github.com/Kozea/Radicale/blob/v3.5.0/CHANGELOG.md).
