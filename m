From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: vaultwarden: add DATA_FOLDER config variable
Date: Sun, 18 Feb 2024 02:32:42 +0000
Message-ID: <289473.c1950815950@nixpkgs.nixlore.dev>
In-Reply-To: <289473@nixpkgs.nixlore.dev>
References: <289473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289473#issuecomment-1950815950
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to set `services.vaultwarden.config.DATA_FOLDER`. That will override the value.
EDIT: I just see that it wouldn't change the value used in the backup-vaultwarden service. Is that the issue?
