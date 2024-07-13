From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustdesk's headless mode.
Date: Sat, 13 Jul 2024 23:54:17 +0000
Message-ID: <323554.c2227140800@nixpkgs.nixlore.dev>
In-Reply-To: <323554@nixpkgs.nixlore.dev>
References: <323554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323554#issuecomment-2227140800
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sometimes report that the root permission is required. However it runs with root. I think that's because it didn't detect the services correctly and it tries to install the service. We should find some ways to make it happy.
