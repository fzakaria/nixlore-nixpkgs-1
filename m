From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus-broker: 36 -> 37
Date: Sat, 21 Jun 2025 08:46:11 +0000
Message-ID: <417365.c2993467305@nixpkgs.nixlore.dev>
In-Reply-To: <417365@nixpkgs.nixlore.dev>
References: <417365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417365#issuecomment-2993467305
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so there's at least one problem: when upgrading from 36, the reload operation times out, because it's trying to do the new thing when it should be trying to do the old thing. I wonder if there's something we can do about this...
