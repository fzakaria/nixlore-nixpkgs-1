From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chatterino2: generalize expression; chatterino7: init at 7.5.2; chatterino2: 2.5.1 -> 2.5.2
Date: Sun, 05 Jan 2025 18:31:22 +0000
Message-ID: <371181.c2571713238@nixpkgs.nixlore.dev>
In-Reply-To: <371181@nixpkgs.nixlore.dev>
References: <371181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371181#issuecomment-2571713238
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably `override` / `overrideAttrs` directly on chatterino2 would help to circumvent the nixpkgs-vet failure?
