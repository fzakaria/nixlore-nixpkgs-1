From: "martinholters" <martinholters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Service network-addresses-<iface>.service fails if an address is already assigned to an interface.
Date: Sun, 02 Jun 2024 19:21:47 +0000
Message-ID: <306841.c2143993817@nixpkgs.nixlore.dev>
In-Reply-To: <306841@nixpkgs.nixlore.dev>
References: <306841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306841#issuecomment-2143993817
X-GitHub-Login: martinholters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has this regressed in some way in 24.05? I have extra addresses configured on `lo` and it now fails due this issue because 127.0.0.1 seems to be configured before `network-addresses-lo.service` runs. But it did work before I updated to 24.05.
