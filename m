From: "henningphan" <henningphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feat: support providing a secret file to frp service
Date: Tue, 25 Mar 2025 00:23:29 +0000
Message-ID: <391108.c2749718124@nixpkgs.nixlore.dev>
In-Reply-To: <391108@nixpkgs.nixlore.dev>
References: <391108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391108#issuecomment-2749718124
X-GitHub-Login: henningphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems we are partially blocked at least for the use case when we want to use auth.token, the server config doesnt support includes statements. Still possible to provide certs though.
