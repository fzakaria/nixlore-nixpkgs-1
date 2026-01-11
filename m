From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] The great python3.8 purge [1] (python == 3.5)
Date: Sun, 11 Jan 2026 17:31:02 +0000
Message-ID: <312552.c3735131046@nixpkgs.nixlore.dev>
In-Reply-To: <312552@nixpkgs.nixlore.dev>
References: <312552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312552#issuecomment-3735131046
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The disabled attribute is for nixpkgs consumption only. It does not make sense to keep it around for Python versions we don't ship anymore.

I'm absolutely for structural cleanup like that.
