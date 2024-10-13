From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-generate-config: observe device label if present
Date: Sun, 13 Oct 2024 09:44:01 +0000
Message-ID: <339995.c2408906136@nixpkgs.nixlore.dev>
In-Reply-To: <339995@nixpkgs.nixlore.dev>
References: <339995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339995#issuecomment-2408906136
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't change any packages; only newly generated hardware configurations are affected.

Automated installations may still be affected by this, so this is worth adding to the release notes. Could you do that?
