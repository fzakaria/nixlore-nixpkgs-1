From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui: timeout
Date: Tue, 10 Dec 2024 15:24:05 +0000
Message-ID: <307462.c2532027018@nixpkgs.nixlore.dev>
In-Reply-To: <307462@nixpkgs.nixlore.dev>
References: <307462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307462#issuecomment-2532027018
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is weird. Unfortunately, I'm not exactly sure how to debug this. A solution I can think of is to look at the logs and see if something weird is happening using both OpenVPN and Wireguard:
`~/.cache/Proton/VPN/logs/vpn-app.log`
First take a look at that file to make sure that there aren't any sensitive data displayed there.
