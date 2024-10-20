From: "hexadecimalDinosaur" <hexadecimalDinosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detect-it-easy: init at 3.09
Date: Sun, 20 Oct 2024 13:37:26 +0000
Message-ID: <349841.c2424965950@nixpkgs.nixlore.dev>
In-Reply-To: <349841@nixpkgs.nixlore.dev>
References: <349841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349841#issuecomment-2424965950
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks again @zi3m5f, didn't spot the issues in Detect It Easy's `install.sh` which led to me writing a postInstall phase. Seems to be working a lot better with the changes you suggested.
