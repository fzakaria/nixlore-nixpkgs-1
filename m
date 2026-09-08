From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NGINX: Add RATE LIMITING
Date: Tue, 08 Sep 2026 10:04:53 +0000
Message-ID: <393921.c5583333029@nixpkgs.nixlore.dev>
In-Reply-To: <393921@nixpkgs.nixlore.dev>
References: <393921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393921#issuecomment-5583333029
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's desirable to add every single option in nginx to a Nix option-set.
As discussed in here, going via extraConfig-style options is the recommended way to go.
Closing.
