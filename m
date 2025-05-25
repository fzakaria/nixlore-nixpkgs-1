From: "natsukagami" <natsukagami@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/peertube: crash on youtubeDL video import
Date: Sun, 25 May 2025 15:04:58 +0000
Message-ID: <397475.c2907879111@nixpkgs.nixlore.dev>
In-Reply-To: <397475@nixpkgs.nixlore.dev>
References: <397475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397475#issuecomment-2907879111
X-GitHub-Login: natsukagami
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `@spawn` to `SystemCallFilter` should resolve it
