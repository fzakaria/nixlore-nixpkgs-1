From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Freenet plugin WebofTrust fails to install
Date: Thu, 23 Nov 2023 18:14:06 +0000
Message-ID: <264890.c1824795417@nixpkgs.nixlore.dev>
In-Reply-To: <264890@nixpkgs.nixlore.dev>
References: <264890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264890#issuecomment-1824795417
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirming, that this is reproducible.

>        at plugins.WebOfTrust.WebOfTrust.openDatabase(WebOfTrust.java:676)

my guess would be, that it tries to open a new database in the nix store dir, which is read-only.
