From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] appium-inspector: init at 2024.3.1
Date: Fri, 07 Jun 2024 12:09:04 +0000
Message-ID: <295120.c2154705057@nixpkgs.nixlore.dev>
In-Reply-To: <295120@nixpkgs.nixlore.dev>
References: <295120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295120#issuecomment-2154705057
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged this from source in #286487, but it got reverted because upstream still depends on insecure electron versions which got removed from nixpkgs. Shipping insecure upstream binaries is probably even worse.
