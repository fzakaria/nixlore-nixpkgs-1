From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlite: 3.48.0 -> 3.50.1
Date: Tue, 15 Apr 2025 20:05:50 +0000
Message-ID: <398702.c2807357748@nixpkgs.nixlore.dev>
In-Reply-To: <398702@nixpkgs.nixlore.dev>
References: <398702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398702#issuecomment-2807357748
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding in tcl gets to the next error

I'm guessing you added it to `buildInputs`, I think it should go into `nativeBuildInputs` – it builds successfully on my machine.
