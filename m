From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.openssh.authorizedKeysInHomedir breaks gitea SSH authentication
Date: Mon, 03 Jun 2024 10:48:10 +0000
Message-ID: <316851.c2144881639@nixpkgs.nixlore.dev>
In-Reply-To: <316851@nixpkgs.nixlore.dev>
References: <316851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316851#issuecomment-2144881639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My stance on this is, don't set the option then. We could probably convince gitea to write into /etc/ssh/authorized_keys.d but that is supposed to be declerative.
