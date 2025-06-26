From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OVMF: include UninstallMemAttrProtocol patch
Date: Thu, 26 Jun 2025 19:30:07 +0000
Message-ID: <420069.c3009693171@nixpkgs.nixlore.dev>
In-Reply-To: <420069@nixpkgs.nixlore.dev>
References: <420069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420069#issuecomment-3009693171
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like upstream considers this a bug in the shim, and even Debian isn't enabling this by default. Is there any reason you can't disable secureboot until RedHat fixes this on their end?
