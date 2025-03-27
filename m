From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitbox-bridge: init
Date: Thu, 27 Mar 2025 16:21:51 +0000
Message-ID: <392817.r2722384218@nixpkgs.nixlore.dev>
In-Reply-To: <392817@nixpkgs.nixlore.dev>
References: <392817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392817#pullrequestreview-2722384218
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rest LGTM:

Commit messages need updating though:

1. nixosTests/bitbox-bridge: init
2. This isn't really needed, AFAIK services.udev.package will still pickup the rules from `lib` fine. But don't just take my word for it, you can verify the path yourself.
3. nixos/bitbox-bridge: init
4. Can be merged with the above commit
