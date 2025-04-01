From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Tue, 01 Apr 2025 10:33:12 +0000
Message-ID: <388939.c2768921184@nixpkgs.nixlore.dev>
In-Reply-To: <388939@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#issuecomment-2768921184
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @MatthieuBarthel The diff itself looks good, but the nixos test is failing with `Exception: unit "postal-smtp.service" is inactive and there are no pending jobs`

Oh thanks I missed that, the tests were running fine locally until I rebased on master. It's fixed for x86_64 (I allowed `@chown` syscalls), I'm gonna try to debug on aarch64 and disable darwin.
