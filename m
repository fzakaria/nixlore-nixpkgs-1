From: "xytovl" <xytovl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.19
Date: Sun, 16 Jun 2024 06:38:08 +0000
Message-ID: <316975.c2171090687@nixpkgs.nixlore.dev>
In-Reply-To: <316975@nixpkgs.nixlore.dev>
References: <316975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316975#issuecomment-2171090687
X-GitHub-Login: xytovl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why set a configuration file at all?
Most of the values match the default, so there is no difference. If some defaults seem to be incorrect, please raise an issue upstream so that we can discuss.

For instance, `tcp_only` adds some additional locking and prevents video data to be prioritized on the network, therefore I don't recommend it when UDP can be used.
