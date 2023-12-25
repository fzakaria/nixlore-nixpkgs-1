From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certificate-ripper: init at 2.2.0
Date: Mon, 25 Dec 2023 13:01:36 +0000
Message-ID: <276299.c1868975564@nixpkgs.nixlore.dev>
In-Reply-To: <276299@nixpkgs.nixlore.dev>
References: <276299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276299#issuecomment-1868975564
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @TomaSajt Certificate ripper has also binaries for arm Linux and also binaries for Mac. Should those be included?

I listed linux and darwin (Mac) as supported platforms in `meta.platforms`, I just haven't been able to test them, as I do not have access to anything other than x86_64-linux.
