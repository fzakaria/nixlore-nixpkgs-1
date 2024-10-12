From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] circt: fix build failure on darwin platform and refactor
Date: Sat, 12 Oct 2024 10:11:58 +0000
Message-ID: <348019.c2408508669@nixpkgs.nixlore.dev>
In-Reply-To: <348019@nixpkgs.nixlore.dev>
References: <348019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348019#issuecomment-2408508669
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilding again seems to have fixed the issue for me.
I think it was because one of the tests timed out.
