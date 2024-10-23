From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr: add user, group, and dataDir options
Date: Wed, 23 Oct 2024 15:55:36 +0000
Message-ID: <350715.c2432712283@nixpkgs.nixlore.dev>
In-Reply-To: <350715@nixpkgs.nixlore.dev>
References: <350715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350715#issuecomment-2432712283
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a systemd issue for your use case: https://github.com/systemd/systemd/issues/25097. Also you may consider mounting `/var/lib` separately.
