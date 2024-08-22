From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: init at 3.7.0
Date: Thu, 22 Aug 2024 02:34:10 +0000
Message-ID: <334274.c2303561067@nixpkgs.nixlore.dev>
In-Reply-To: <334274@nixpkgs.nixlore.dev>
References: <334274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334274#issuecomment-2303561067
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I moved `kata-images` to an internal package and exposed it through `passthru`. I also passed in the `version` so it can't get out of sync with `kata-runtime`.

Thanks for sticking through this one with me :)
