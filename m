From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Mon, 29 Jul 2024 10:16:07 +0000
Message-ID: <310474.c2255542470@nixpkgs.nixlore.dev>
In-Reply-To: <310474@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#issuecomment-2255542470
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador @SuperSandro2000  We recieve `Authorization required, but no authorization protocol specified` in service.

The service try to access Xauthority but I don't know how to allow rustdesk access it.

This was solved and the problem was caused by missing ps tool.😅 It only work on root.

As a solution, I prefer to give less capbility to the programs. But it just doesn't work on non-root user because of the problem mentioned here. As I know, we haven't got any ways to share Xauthority between the user.

If anyone has a better solution, please ping me!
