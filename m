From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: paperless-ngx
Date: Tue, 07 Jan 2025 22:19:35 +0000
Message-ID: <361006.c2576337900@nixpkgs.nixlore.dev>
In-Reply-To: <361006@nixpkgs.nixlore.dev>
References: <361006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361006#issuecomment-2576337900
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

¯\\\_(ツ)\_/¯ the only sysctl I have set is `"kernel.dmesg_restrict" = false`, and I am doubtful that loading the `amd_pstate` kernel module would cause this... I also don't know what to suggest other than "the tests are order-sensitive and therefore broken under xdist if you get unlucky". (but if they are broken on some machines without xdist, then maybe the tests are just broken overall.)

> and fails 100% of the time on machines where it fails.

well, it clearly does not fail 100% of the time for me :)
