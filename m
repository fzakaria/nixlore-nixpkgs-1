From: "kenshineto" <kenshineto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Fri, 18 Jul 2025 23:41:10 +0000
Message-ID: <395534.c3091260603@nixpkgs.nixlore.dev>
In-Reply-To: <395534@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#issuecomment-3091260603
X-GitHub-Login: kenshineto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just updated the package.nix to have it electron call it without building electron into the binary. This removed most of the inputs such as `gtk3` etc. :)
