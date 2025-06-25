From: "Jonas-Sander" <Jonas-Sander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: Endless loading / service not responding after some usage
Date: Wed, 25 Jun 2025 13:05:47 +0000
Message-ID: <419274.c3004703831@nixpkgs.nixlore.dev>
In-Reply-To: <419274@nixpkgs.nixlore.dev>
References: <419274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419274#issuecomment-3004703831
X-GitHub-Login: Jonas-Sander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are using sqlite, right? Can you try switching to postgres?

`services.paperless.database.createLocally = true;` uses postgres right? I tried that and that didn't stop this problem occurring unfortunately.
