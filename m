From: "acuteaangle" <acuteaangle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-firewall-bouncer: init at 0.0.33
Date: Thu, 05 Jun 2025 20:11:16 +0000
Message-ID: <412880.c2946018224@nixpkgs.nixlore.dev>
In-Reply-To: <412880@nixpkgs.nixlore.dev>
References: <412880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412880#issuecomment-2946018224
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~A bit later~~ I'll try to figure out why `--version` gives an empty version. It's really useful to have `versionCheckHook` working: it 
prevents Nix from using stale hashes from old versions, it helps ensure `nix-update-script` is functioning properly, and it act as a very basic test that the binary can run at all. It does, however, need `version` to be a substring of the output.

EDIT:
I won’t be able to get to this tonight.
