From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: merkuro: Contact system tray item is broken
Date: Sat, 03 May 2025 18:52:06 +0000
Message-ID: <403952.c2848757155@nixpkgs.nixlore.dev>
In-Reply-To: <403952@nixpkgs.nixlore.dev>
References: <403952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403952#issuecomment-2848757155
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it work if you add `kdePackages.kcontacts` to `environment.systemPackages`? If so, it needs to be added to the kde-pim module I guess.
