From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-24.05] ffado: fix hash
Date: Thu, 13 Jun 2024 17:32:42 +0000
Message-ID: <318364.c2166404428@nixpkgs.nixlore.dev>
In-Reply-To: <318364@nixpkgs.nixlore.dev>
References: <318364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318364#issuecomment-2166404428
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah sorry I think I don't understand, luochen1990's commit did fix the hash, but when looking at the commit history it seems like your revert just put it back to the incorrect value ? Please correct me if I am wrong

The fix was incorrectly targeted at master branch, thus was reverted and retargeted staging. I think it hasn't made its way to master yet.
