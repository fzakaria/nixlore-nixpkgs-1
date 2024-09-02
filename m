From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: workaround upsteam issue 14778
Date: Mon, 02 Sep 2024 19:26:44 +0000
Message-ID: <292446.c2325229665@nixpkgs.nixlore.dev>
In-Reply-To: <292446@nixpkgs.nixlore.dev>
References: <292446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292446#issuecomment-2325229665
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ShamrockLee

You can't trigger the bug in the sandbox, as it requires having a /run/opengl-driver to be accessible and you probably need to have an X server available. Using proprietary nvidia drivers will preclude you from testing this, also.
