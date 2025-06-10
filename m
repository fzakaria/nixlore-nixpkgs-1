From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Tue, 10 Jun 2025 23:20:12 +0000
Message-ID: <371556.c2960795739@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-2960795739
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SanferDsouza Teleport in WiFiMan is a proprietary WireGuard VPN.

I believe it works by first contacting the UniFi server to retrieve the remote device’s information and prepare it for the connection.

I’m not certain where the 400 error code originated, but I don’t think the source code is publicly available for review.
