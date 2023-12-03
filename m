From: "povik" <povik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: add option to build with Python binding
Date: Sun, 03 Dec 2023 16:42:57 +0000
Message-ID: <271233.c1837534616@nixpkgs.nixlore.dev>
In-Reply-To: <271233@nixpkgs.nixlore.dev>
References: <271233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271233#issuecomment-1837534616
X-GitHub-Login: povik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, instead of introducing a new passthru, isn't this exactly the job for `propagatedBuildInputs`? Whatever we decide, I should be able to write the patch for it.
