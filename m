From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: move IPC path to /run/clash-verge-rev/service.sock for better security
Date: Sat, 28 Jun 2025 06:12:45 +0000
Message-ID: <420530.c3015011829@nixpkgs.nixlore.dev>
In-Reply-To: <420530@nixpkgs.nixlore.dev>
References: <420530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420530#issuecomment-3015011829
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Prince213 It place his IPC under /tmp. We need /tmp for everyone to read. Or we move it to another place.
