From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrq: init at 0.3.5
Date: Sun, 06 Oct 2024 14:28:41 +0000
Message-ID: <345123.c2395460754@nixpkgs.nixlore.dev>
In-Reply-To: <345123@nixpkgs.nixlore.dev>
References: <345123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345123#issuecomment-2395460754
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ghpzin thanks a lot for figuring that out, I'm not sure how I didn't catch this earlier. Amended in https://github.com/NixOS/nixpkgs/pull/346888, the better way is to use the `sourceRoot` variable.
