From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneanime: init at 1.3.6
Date: Thu, 05 Dec 2024 12:33:17 +0000
Message-ID: <361485.c2520198083@nixpkgs.nixlore.dev>
In-Reply-To: <361485@nixpkgs.nixlore.dev>
References: <361485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361485#issuecomment-2520198083
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Invalid argument(s): Failed to lookup symbol 'TranTW2S': /nix/store/ya650cfn1kklawvk8b4lnak4zkqy7zv5-opencc-1.1.9/lib/libopencc.so: undefined symbol: TranTW2S

That's a generated dlopen call. Any hope to fix it (override version? or update our version?)
