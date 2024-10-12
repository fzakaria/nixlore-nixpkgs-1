From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] circt: fix build failure on darwin platform and refactor
Date: Sat, 12 Oct 2024 20:51:40 +0000
Message-ID: <348019.c2408696807@nixpkgs.nixlore.dev>
In-Reply-To: <348019@nixpkgs.nixlore.dev>
References: <348019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348019#issuecomment-2408696807
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like ofborg is timing out for Darwin builds.
@SharzyL @sequencer Can you confirm this fixes the issue on Darwin?
