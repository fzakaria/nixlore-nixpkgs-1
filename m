From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbd: init at 1.50-unstable-2016-01-04
Date: Sun, 25 Feb 2024 09:24:14 +0000
Message-ID: <288104.c1962869187@nixpkgs.nixlore.dev>
In-Reply-To: <288104@nixpkgs.nixlore.dev>
References: <288104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288104#issuecomment-1962869187
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ssh can listen on ports other than 22.

I mean in a pentesting scenario: think you are a security consultant that is pentesting a customer company. The customer company deployed a SOC, IDS/IPS, network traffic monitor and so on. And it has also a firewall blocking standard ports like 22. As a pentester, I can try to inject a reverse shell that contacts pentester client that is listening by dbd. The traffic is encrypted so the network traffic monitor cannot inspect it.
