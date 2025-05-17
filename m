From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: broken on x86_64-darwin
Date: Sat, 17 May 2025 23:36:21 +0000
Message-ID: <408192.c2888639278@nixpkgs.nixlore.dev>
In-Reply-To: <408192@nixpkgs.nixlore.dev>
References: <408192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/408192#issuecomment-2888639278
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probable root cause is purego: https://github.com/golang/go/issues/73617
