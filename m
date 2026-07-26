From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mullvad-vpn: build from source, inherit mullvad version
Date: Sun, 26 Jul 2026 13:10:07 +0000
Message-ID: <414831.c5083612189@nixpkgs.nixlore.dev>
In-Reply-To: <414831@nixpkgs.nixlore.dev>
References: <414831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414831#issuecomment-5083612189
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now builds 2026.3 and passes the full test suite. I've rebased to the latest master.

@airone01, @jackrosenberg (once you're back from your vacation), and anyone else who uses Mullvad: Please do test the module to see if LWO obfuscation and DAITA are both working, and if it correctly gives you migration instructions. The easiest way to do so is to set your Nixpkgs flake input to `github:aktaboot/nixpkgs/mullvad-vpn-source` and rebuild.
