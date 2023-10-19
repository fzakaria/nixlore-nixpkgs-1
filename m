From: "dscottboggs" <dscottboggs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Element Desktop fails to load properly looking for i18n/strings/en-US.json
Date: Thu, 19 Oct 2023 14:18:17 +0000
Message-ID: <261997.c1771089126@nixpkgs.nixlore.dev>
In-Reply-To: <261997@nixpkgs.nixlore.dev>
References: <261997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261997#issuecomment-1771089126
X-GitHub-Login: dscottboggs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed. Issue clears up after

```console
$ rm -rf ~/.config/Element/GPUCache
```
