From: "kescherCode" <kescherCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: Make kbrequest.target configurable
Date: Tue, 26 Mar 2024 23:16:27 +0000
Message-ID: <299310.c2021624151@nixpkgs.nixlore.dev>
In-Reply-To: <299310@nixpkgs.nixlore.dev>
References: <299310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299310#issuecomment-2021624151
X-GitHub-Login: kescherCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is demand, the default can always be reverted to rescue.target. However, I highly suggest not changing this default unless it's for a release backport (consistent behaviour etc.)
