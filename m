From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openterface-qt: 0.3.12 -> 0.3.14
Date: Sun, 01 Jun 2025 20:15:53 +0000
Message-ID: <412456.c2927822544@nixpkgs.nixlore.dev>
In-Reply-To: <412456@nixpkgs.nixlore.dev>
References: <412456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412456#issuecomment-2927822544
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes a commit that changes the firmware download URL from a plaintext HTTP to an HTTPS one. https://github.com/TechxArtisanStudio/Openterface_QT/pull/277/files

I would thus consider this version bump to be fixing a mild security issue, and recommend backporting to 25.05 and perhaps 24.11.
