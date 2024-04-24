From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: 1.27.5 -> 1.30.1
Date: Wed, 24 Apr 2024 17:55:09 +0000
Message-ID: <306529.c2075519971@nixpkgs.nixlore.dev>
In-Reply-To: <306529@nixpkgs.nixlore.dev>
References: <306529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306529#issuecomment-2075519971
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're going to add 1.28.x, please do not add it until after the NixOS 24.05 branch off; it will go EOL before NixOS 24.05 goes EOL. 1.29.x would be fine but that's not super helpful for Envoy...
