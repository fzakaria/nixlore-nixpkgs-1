From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sat, 27 Jul 2024 21:30:30 +0000
Message-ID: <330303.c2254259102@nixpkgs.nixlore.dev>
In-Reply-To: <330303@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#issuecomment-2254259102
X-GitHub-Login: pcasaretto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully built and run. However, it seems that we might be missing some functionality related to patterns.
Open a Gameboy ROM with the pre-built image from the official Releases I get this behavior:

https://github.com/user-attachments/assets/4aec1c3b-9c0c-463f-a3dd-a407952925bf

The same does not happen with our version.
Investigating.
