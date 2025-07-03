From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Thu, 03 Jul 2025 10:40:06 +0000
Message-ID: <411958.c3031777367@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3031777367
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also consider that this prevents further testing, on such machines.

I agree, and I hadn't thought of that. It's possible to disable tests manually, but that's too inconvenient.

I simply blacklisted **18beta1** version from numaSupport:

[`66ea1f4` (#411958)](https://github.com/NixOS/nixpkgs/pull/411958/commits/66ea1f4215f8caa83397f049e556efcde76d895a)
