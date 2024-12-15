From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: timeout
Date: Sun, 15 Dec 2024 19:10:12 +0000
Message-ID: <307462.c2544007862@nixpkgs.nixlore.dev>
In-Reply-To: <307462@nixpkgs.nixlore.dev>
References: <307462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307462#issuecomment-2544007862
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a first glance, it looks like an authentication issue... For now:
1. Can you confirm that you can connect to the VPN on a different machine? For example, install the ProtonVPN app on your iOS/Android machine and see if it works as expected for your account.
2. If everything is working as expected, can you:
      I. Open the app and disconnect your account
      II. Exit the app
      III. Remove the `~/.cache/Proton` directory (preferable, keep a backup of it somewhere before removing)
      IV. Start the application, log back into your account and see if it works
