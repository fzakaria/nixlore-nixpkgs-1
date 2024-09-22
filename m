From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boilr: run nixfmt; fix build
Date: Sun, 22 Sep 2024 07:36:15 +0000
Message-ID: <343286.c2365771801@nixpkgs.nixlore.dev>
In-Reply-To: <343286@nixpkgs.nixlore.dev>
References: <343286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343286#issuecomment-2365771801
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@foolnotion Upstream doesn't update for so long. The solution now is running it on Xwayland. We just fix ourself by partilly backport from time-rs. I do not think we should squash them into one commit because they are doing different thing.
