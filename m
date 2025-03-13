From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: support system wide pipewire-pulse service
Date: Thu, 13 Mar 2025 17:42:55 +0000
Message-ID: <389565.c2722171885@nixpkgs.nixlore.dev>
In-Reply-To: <389565@nixpkgs.nixlore.dev>
References: <389565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389565#issuecomment-2722171885
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't it be automatically pulled in since `WantedBy=pipewire.service`?
