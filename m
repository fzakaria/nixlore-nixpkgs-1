From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire has a huge build-time closure
Date: Fri, 26 Jul 2024 20:35:14 +0000
Message-ID: <330250.c2253470808@nixpkgs.nixlore.dev>
In-Reply-To: <330250@nixpkgs.nixlore.dev>
References: <330250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330250#issuecomment-2253470808
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The primary question of this issue is: Does this actually lose us features?

Or could we simply link against a minimal libpipewire and then run fully-featured daemons at runtime?
