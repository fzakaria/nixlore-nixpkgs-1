From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mricron: init at 1.0.20190902
Date: Fri, 19 Jul 2024 04:23:55 +0000
Message-ID: <301030.c2238089071@nixpkgs.nixlore.dev>
In-Reply-To: <301030@nixpkgs.nixlore.dev>
References: <301030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301030#issuecomment-2238089071
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that all files from `./Resources/*` have executable permission. Is this necessary for `mricron` to work? Or can we install them as `444` ?
