From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wechat: init at 4.0.0.30 (linux) / 4.0.0.5 (darwin)
Date: Sat, 16 Nov 2024 00:08:01 +0000
Message-ID: <354332.c2480186027@nixpkgs.nixlore.dev>
In-Reply-To: <354332@nixpkgs.nixlore.dev>
References: <354332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354332#issuecomment-2480186027
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't crash, but has other problems.

- It forces the mouse cursor style. This problem doesn't appear in `wechat-uos` or #354355.
- Browser windows cannot open. This problem also appears in #354355, but not in `wechat-uos`.
