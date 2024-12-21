From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mullvad: 2024.6 -> 2024.8 and mullvad-vpn: 2024.7 -> 2024.8
Date: Sat, 21 Dec 2024 11:00:18 +0000
Message-ID: <365361.c2558083640@nixpkgs.nixlore.dev>
In-Reply-To: <365361@nixpkgs.nixlore.dev>
References: <365361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365361#issuecomment-2558083640
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(2024.8 includes [security fixes](https://mullvad.net/en/blog/the-report-for-the-2024-security-audit-of-the-app-is-now-available). Some marked as `high`, but they're all very hard to exploit in practice.)

This will need a manual backport: #367073
