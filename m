From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecapture: init at 0.8.6
Date: Tue, 24 Sep 2024 08:42:27 +0000
Message-ID: <343001.c2370643444@nixpkgs.nixlore.dev>
In-Reply-To: <343001@nixpkgs.nixlore.dev>
References: <343001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343001#issuecomment-2370643444
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa  `-static` is still needed. Some error was reported by libc if compile without `-static`.
