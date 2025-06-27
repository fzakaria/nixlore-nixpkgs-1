From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: move IPC path to /run/clash-verge-rev/service.sock for better security
Date: Fri, 27 Jun 2025 23:31:24 +0000
Message-ID: <420530.c3014646552@nixpkgs.nixlore.dev>
In-Reply-To: <420530@nixpkgs.nixlore.dev>
References: <420530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420530#issuecomment-3014646552
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Prince213 It's clear. This program will create IPC for other programs in userspace. This systemd harden options is typical.
