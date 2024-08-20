From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mp4fpsmod: init at 0.27
Date: Tue, 20 Aug 2024 01:37:00 +0000
Message-ID: <333636.c2297799598@nixpkgs.nixlore.dev>
In-Reply-To: <333636@nixpkgs.nixlore.dev>
References: <333636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333636#issuecomment-2297799598
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missed a
`platforms = platforms.all;` -> `platforms = lib.platforms.all;`
