From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin4-desktopmode: runs in flask app despite SERVER_MODE=False
Date: Sun, 04 May 2025 05:40:08 +0000
Message-ID: <401204.c2849021113@nixpkgs.nixlore.dev>
In-Reply-To: <401204@nixpkgs.nixlore.dev>
References: <401204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401204#issuecomment-2849021113
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sure thing. To be clear, `pgadmin4-desktopmode` was created in #215110 due to https://github.com/NixOS/nixpkgs/issues/214892  and its purpose is to allow pgadmin to run on non NixOS systems. I personally thought 

>This version is build with SERVER_MODE set to False. It will require access to ~/.pgadmin/. This version is suitable for single-user deployment or where access to /var/lib/pgadmin cannot be granted or the NixOS module cannot be used (e.g. on MacOS). This should NOT be used in combination with the NixOS module pgadmin as they will interfere.

would be clear enough, but I'm open to suggestions on how to reword it
