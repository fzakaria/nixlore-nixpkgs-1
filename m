From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redlib: 0.35.1-unstable-2024-11-01 -> 0.35.1-unstable-2024-11-22
Date: Sun, 24 Nov 2024 14:55:39 +0000
Message-ID: <358226.c2496045356@nixpkgs.nixlore.dev>
In-Reply-To: <358226@nixpkgs.nixlore.dev>
References: <358226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358226#issuecomment-2496045356
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test is broken:
```
redlib[825]:  ERROR redlib::oauth > Failed to create OAuth client. Retrying in 5 seconds...
redlib[825]:  ERROR redlib::oauth > Failed to create OAuth client. Retrying in 5 seconds...
```
but it has been like this since [last week](https://hydra.nixos.org/build/278996073). Can you fix it?
