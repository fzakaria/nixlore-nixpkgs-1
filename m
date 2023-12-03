From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler: fix hash
Date: Sun, 03 Dec 2023 08:26:46 +0000
Message-ID: <271667.c1837407725@nixpkgs.nixlore.dev>
In-Reply-To: <271667@nixpkgs.nixlore.dev>
References: <271667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271667#issuecomment-1837407725
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it's due to `fetchgit` not being deterministic when using `fetchSubmodules` and `deepClone` see #100498 and #8567
