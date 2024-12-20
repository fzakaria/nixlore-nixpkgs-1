From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spacenavd service not enabled despite being enabled in config
Date: Fri, 20 Dec 2024 10:49:38 +0000
Message-ID: <366684.c2556753964@nixpkgs.nixlore.dev>
In-Reply-To: <366684@nixpkgs.nixlore.dev>
References: <366684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366684#issuecomment-2556753964
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like nixos does not pull the `WantedBy` directive from the upstream service unit https://github.com/NixOS/nixpkgs/issues/81138

Thanks for the report. I [added it](https://github.com/NixOS/nixpkgs/pull/366768).
