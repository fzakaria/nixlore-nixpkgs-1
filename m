From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/klipper: preserve SAVE_CONFIG for nixos-managed config
Date: Thu, 09 Jan 2025 04:08:42 +0000
Message-ID: <370704.c2579143115@nixpkgs.nixlore.dev>
In-Reply-To: <370704@nixpkgs.nixlore.dev>
References: <370704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370704#issuecomment-2579143115
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah that would be ideal, but the reason I thought of the new option was because the change would be breaking. So we'd need some kind of transitory option between old state versions and new ones.
