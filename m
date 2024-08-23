From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot remount /etc while rebuilding with `etc.overlay` enabled
Date: Fri, 23 Aug 2024 11:52:04 +0000
Message-ID: <303262.c2306933235@nixpkgs.nixlore.dev>
In-Reply-To: <303262@nixpkgs.nixlore.dev>
References: <303262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303262#issuecomment-2306933235
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you provide kernel logs with `dmesg` for this mount call? Otherwise I cannot tell what's going on. It looks like it fails to mount the metadata image.
