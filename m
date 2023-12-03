From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zammad: 5.1.4 -> 6.1.0
Date: Sun, 03 Dec 2023 10:14:46 +0000
Message-ID: <269469.c1837433226@nixpkgs.nixlore.dev>
In-Reply-To: <269469@nixpkgs.nixlore.dev>
References: <269469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269469#issuecomment-1837433226
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed. The problem was a replaced systemd unit in the module.

@ofborg test zammad
@ofborg build zammad
