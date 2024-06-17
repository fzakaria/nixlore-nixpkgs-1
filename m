From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCodium broken on MacOS
Date: Mon, 17 Jun 2024 19:30:06 +0000
Message-ID: <320494.c2174262526@nixpkgs.nixlore.dev>
In-Reply-To: <320494@nixpkgs.nixlore.dev>
References: <320494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320494#issuecomment-2174262526
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DerRockWolf managed to get the same error on another M1 machine - you can then navigate to `Settings -> Privacy & Security`, and you should see a message saying that `VSCodium could not be opened`.

If you click on `Open Anyway`, that will open VSCodium, and it will start working after that
