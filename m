From: "jeremyschlatter" <jeremyschlatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bend: init at 0.2.9
Date: Mon, 20 May 2024 07:25:22 +0000
Message-ID: <312972.r2065543048@nixpkgs.nixlore.dev>
In-Reply-To: <312972@nixpkgs.nixlore.dev>
References: <312972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312972#pullrequestreview-2065543048
X-GitHub-Login: jeremyschlatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on aarch64-darwin, looks good to me.

Bit of a nit, but probably better to reorder the commits so `maintainers: add k3yss` comes first. As it is `lib.maintainers.k3yss` not defined when it is first used in `bend: init at 0.2.9`.
