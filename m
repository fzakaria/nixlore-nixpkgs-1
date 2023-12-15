From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: Dont add samba a second time to `environment.systemPackages`
Date: Fri, 15 Dec 2023 08:41:06 +0000
Message-ID: <270958.c1857492147@nixpkgs.nixlore.dev>
In-Reply-To: <270958@nixpkgs.nixlore.dev>
References: <270958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270958#issuecomment-1857492147
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note: kdenetwork-filesharing has never worked properly for me, perhaps due to [weird way of detecting samba](https://invent.kde.org/network/kdenetwork-filesharing/-/blob/master/samba/filepropertiesplugin/sambausershareplugin.cpp?ref_type=heads#L114-118). May be it's not even needed in closure.
