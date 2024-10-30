From: "rypervenche" <rypervenche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: add zh-TW locale
Date: Wed, 30 Oct 2024 03:44:31 +0000
Message-ID: <344294.c2445770075@nixpkgs.nixlore.dev>
In-Reply-To: <344294@nixpkgs.nixlore.dev>
References: <344294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344294#issuecomment-2445770075
X-GitHub-Login: rypervenche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated the commit to only add the "zh-TW" locale and also updated the PR name.

The two locales are roughly the same size:
`du -s /nix/store/gwb0d8vkgl3llmsvcyk3s63z27ydri77-libreoffice-24.2.5.2/lib/libreoffice/help/zh-{CN,TW}`
**33180**	/nix/store/gwb0d8vkgl3llmsvcyk3s63z27ydri77-libreoffice-24.2.5.2/lib/libreoffice/help/zh-CN
**32512**	/nix/store/gwb0d8vkgl3llmsvcyk3s63z27ydri77-libreoffice-24.2.5.2/lib/libreoffice/help/zh-TW
