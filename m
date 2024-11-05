From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webex-44.8-0-.0404 fails to start
Date: Tue, 05 Nov 2024 11:56:22 +0000
Message-ID: <353682.c2456976262@nixpkgs.nixlore.dev>
In-Reply-To: <353682@nixpkgs.nixlore.dev>
References: <353682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353682#issuecomment-2456976262
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you check if deleting WebexLauncher folder helps: `rm -rf ~/.local/share/WebexLauncher` ?

Webex has autoupdate "feature" that can prevent application to start.
