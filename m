From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simple64: init at 2024.09.1; simple64-netplay-server: init at 2024.06.1
Date: Thu, 04 Apr 2024 12:10:16 +0000
Message-ID: <301287.c2037009389@nixpkgs.nixlore.dev>
In-Reply-To: <301287@nixpkgs.nixlore.dev>
References: <301287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301287#issuecomment-2037009389
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out unofficial builds can't authenticate against the official servers (asked about this on their Discord). I added a more verbose error message for authentication failures, suggesting to run your own server.
