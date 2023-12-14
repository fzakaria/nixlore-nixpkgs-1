From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] waagent: cleanups
Date: Thu, 14 Dec 2023 14:22:22 +0000
Message-ID: <274220.c1855942596@nixpkgs.nixlore.dev>
In-Reply-To: <274220@nixpkgs.nixlore.dev>
References: <274220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274220#issuecomment-1855942596
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the nicer way than hardcoding the absolute path in the udev files is actually `services.udev.path`, which also includes some defaults.
