From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden.webvault: unbreak on aarch64
Date: Sun, 14 Jul 2024 17:49:01 +0000
Message-ID: <327019.c2227426707@nixpkgs.nixlore.dev>
In-Reply-To: <327019@nixpkgs.nixlore.dev>
References: <327019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327019#issuecomment-2227426707
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test vaultwarden

It's required to run the vaultwarden test for webvault to be built & cached by hydra 🤦‍♂️
Maybe we could add it as a regular package?
