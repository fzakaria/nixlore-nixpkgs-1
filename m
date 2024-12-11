From: "Ben9986" <Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```onedrive v2.5.3``` service does not exist
Date: Wed, 11 Dec 2024 16:38:57 +0000
Message-ID: <363336.c2536508130@nixpkgs.nixlore.dev>
In-Reply-To: <363336@nixpkgs.nixlore.dev>
References: <363336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363336#issuecomment-2536508130
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does `cat /etc/systemd/user/onedrive@.service` and `cat /run/current-system/etc/systemd/user/onedrive@.service` give you?
Did you ever have this working before you updated recently? Or has it always been broken for you?
I'm very confused honestly, hopefully someone else will have the same problem or know what's happening.
