From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fix: use pyproject.toml specified version for dooit's textual
Date: Sun, 29 Sep 2024 04:50:04 +0000
Message-ID: <344344.c2381106791@nixpkgs.nixlore.dev>
In-Reply-To: <344344@nixpkgs.nixlore.dev>
References: <344344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344344#issuecomment-2381106791
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should use the last suggested change in combination with removing [this](https://github.com/NixOS/nixpkgs/pull/344344/files#diff-29b7c99aa2c5d6aaa43c83a175079410164800e661676afb7411efe20a471cf7R27) line if you want to ensure we stay in line with your [upstream](https://github.com/kraanzu/dooit/blob/d0a6fe20e77cbb722042d9e711b2c5d7ff931c61/pyproject.toml#L19) version dependency better.
