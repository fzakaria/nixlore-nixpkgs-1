From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ndppd race condition with network interface renaming
Date: Wed, 04 Dec 2024 10:42:26 +0000
Message-ID: <360393.c2516922354@nixpkgs.nixlore.dev>
In-Reply-To: <360393@nixpkgs.nixlore.dev>
References: <360393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360393#issuecomment-2516922354
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure about whether extra escaping is needed (interfaces with a dash in the name for instance).

"sys-subsystem-net-devices-${utils.escapeSystemdPath iface}.device"
