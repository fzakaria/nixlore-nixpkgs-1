From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: silverbullet crashes after restarting the service
Date: Tue, 09 Sep 2025 10:34:22 +0000
Message-ID: <354003.c3270054353@nixpkgs.nixlore.dev>
In-Reply-To: <354003@nixpkgs.nixlore.dev>
References: <354003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354003#issuecomment-3270054353
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by https://github.com/NixOS/nixpkgs/pull/441299, thanks :)

I confirmed the reproducer from this issue resulted in no error after the PR and gave the `window is not defined` error when reverting the PR.
