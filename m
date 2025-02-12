From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bwa-mem2: fix compilation issue
Date: Wed, 12 Feb 2025 23:03:23 +0000
Message-ID: <380725.c2655033174@nixpkgs.nixlore.dev>
In-Reply-To: <380725@nixpkgs.nixlore.dev>
References: <380725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380725#issuecomment-2655033174
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you check if libsafestring_shared.so  exits on darwin ? If it's just libsafestring_shared.a that is built, or if the name is different, we can manage. If nothing is built, we'll have to mark it as broken I guess. Sorry :/
