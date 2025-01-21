From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Tue, 21 Jan 2025 20:30:34 +0000
Message-ID: <367433.c2605677545@nixpkgs.nixlore.dev>
In-Reply-To: <367433@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#issuecomment-2605677545
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What did you need to change?

`adminpassFile` was set to a `/run/credentials/...` path already and this broke `nextcloud-setup` in the credentials setup phase.

Also, I had another service for generating previews for new images as a systemd timer and inherited `ExecCOndition` from nextcloud-setup which broke evaluation.
