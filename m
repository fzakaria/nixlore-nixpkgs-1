From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghidra: don't ignore the GDK_SCALE variable to scale on Hidpi
Date: Fri, 31 Jan 2025 18:16:03 +0000
Message-ID: <378058.c2628020680@nixpkgs.nixlore.dev>
In-Reply-To: <378058@nixpkgs.nixlore.dev>
References: <378058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378058#issuecomment-2628020680
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think something like `_JAVA_OPTIONS="-Dsun.java2d.uiScale=2" ghidra` used to work as a workaround
