From: "Aeva" <Aeva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangerine: init at 2024-04-05
Date: Thu, 04 Apr 2024 23:42:32 +0000
Message-ID: <301672.c2038454221@nixpkgs.nixlore.dev>
In-Reply-To: <301672@nixpkgs.nixlore.dev>
References: <301672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301672#issuecomment-2038454221
X-GitHub-Login: Aeva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the check list, darwin builds will need some work, because the preprocessor macros for platform stuff only assume linux and windows as options.  Probably nothing difficult, but nothing I can test with the hardware I have on hand.  I don't know what to expect for `aarch64`.  It might work without modification?  I was very surprised when I built tangerine on risc-v and it just worked, so maybe aarch64 will too.
