From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldwarden: init at 0.2.7
Date: Sun, 07 Jan 2024 11:21:47 +0000
Message-ID: <278362.c1880029350@nixpkgs.nixlore.dev>
In-Reply-To: <278362@nixpkgs.nixlore.dev>
References: <278362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278362#issuecomment-1880029350
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the required system services should be directly be installed in the package or setup by a NixOS module. The imperative `setup` commands don't fit NixOS very well.

I couldn't find the required file, so I think it is generated at runtime. @quexten what do you think? Do you have plans to have a preset file so we can copy from? Do you want to have a hardcoded file or let upstream handle the service? Keep in mind that it would be desirable to have a service in NixOS in case your app gets options to be enabled etc.
