From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{wg-quick,wireguard}: add AmneziaWG support
Date: Sun, 26 Jan 2025 16:52:26 +0000
Message-ID: <341663.r2574333933@nixpkgs.nixlore.dev>
In-Reply-To: <341663@nixpkgs.nixlore.dev>
References: <341663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341663#pullrequestreview-2574333933
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add an assertion for `networking.wireguard.useNetworkd == false`. This option should be disabled for amneziawg because systemd doesn't implement it. This can also be just a note in the option description, I'll leave it up to you. I will merge this PR after that given that nobody objects.
