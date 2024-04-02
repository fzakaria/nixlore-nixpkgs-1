From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hostapd: remove managementFrameProtection in favour of clearer default
Date: Tue, 02 Apr 2024 19:49:41 +0000
Message-ID: <263138.c2032979588@nixpkgs.nixlore.dev>
In-Reply-To: <263138@nixpkgs.nixlore.dev>
References: <263138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263138#issuecomment-2032979588
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have raspberry PI 5 and it cannot connect to a nixos router with the current defaults with `WPA-PSK-SHA256`. Forcing `management frame protection (MFP)` by setting `ieee80211w=2` fixes the issue.
