From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furmark: init at 2.3.0.0
Date: Wed, 22 May 2024 17:31:01 +0000
Message-ID: <290458.c2125387082@nixpkgs.nixlore.dev>
In-Reply-To: <290458@nixpkgs.nixlore.dev>
References: <290458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290458#issuecomment-2125387082
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alr, so something like this should be enough?
https://github.com/NixOS/nixpkgs/blob/b72dc8eb43c18bcbf9e9fa6f1768431aaf297294/pkgs/by-name/mq/mqttx/package.nix#L24-L25

should we do it in both version and src?
