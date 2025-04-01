From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sstp: server certificate verification fails
Date: Tue, 01 Apr 2025 15:14:39 +0000
Message-ID: <395206.c2769715173@nixpkgs.nixlore.dev>
In-Reply-To: <395206@nixpkgs.nixlore.dev>
References: <395206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395206#issuecomment-2769715173
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: adding `--ca-cert /etc/ssl/certs/ca-bundle.crt` to the command line fixes the issue (as suggested in https://forum.manjaro.org/t/cant-connect-to-sstp-vpn/152539).
