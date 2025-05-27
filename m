From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nekoray: fix TUN functionality
Date: Tue, 27 May 2025 01:54:33 +0000
Message-ID: <410840.c2910889973@nixpkgs.nixlore.dev>
In-Reply-To: <410840@nixpkgs.nixlore.dev>
References: <410840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410840#issuecomment-2910889973
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`setuid` is a backup when upstream breaks something (for example by adding another command checking root privilege)
