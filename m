From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: set PAPERLESS_SECRET_KEY
Date: Thu, 19 Oct 2023 17:29:22 +0000
Message-ID: <261867.c1771423163@nixpkgs.nixlore.dev>
In-Reply-To: <261867@nixpkgs.nixlore.dev>
References: <261867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261867#issuecomment-1771423163
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be good to let the user be able to set this. It would make it easier to migrate the service between machines in case they are storing their secrets in something like sops-nix. In case it's unset we generate one?
