From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid Two Sets of systemd Binaries in System Closure
Date: Fri, 20 Oct 2023 11:02:17 +0000
Message-ID: <261798.c1772534051@nixpkgs.nixlore.dev>
In-Reply-To: <261798@nixpkgs.nixlore.dev>
References: <261798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261798#issuecomment-1772534051
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp 

> I think we can even delete `systemdMinimal` now.

The problem is that some places actually use this as a "minimal systemd" and not as "libudev". :(
