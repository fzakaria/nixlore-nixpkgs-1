From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eapmd5pass: init at 1.5
Date: Fri, 15 Nov 2024 13:12:05 +0000
Message-ID: <298424.c2478781960@nixpkgs.nixlore.dev>
In-Reply-To: <298424@nixpkgs.nixlore.dev>
References: <298424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298424#issuecomment-2478781960
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst added hooks and reformatted. Package builds correctly when setting  `export NIXPKGS_ALLOW_INSECURE=1` to allow older openssl version.
