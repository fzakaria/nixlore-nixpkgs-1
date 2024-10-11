From: "rypervenche" <rypervenche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: add zh-TW locale
Date: Fri, 11 Oct 2024 12:44:23 +0000
Message-ID: <344294.c2407338520@nixpkgs.nixlore.dev>
In-Reply-To: <344294@nixpkgs.nixlore.dev>
References: <344294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344294#issuecomment-2407338520
X-GitHub-Login: rypervenche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahhh yes, it does add a little more than double the size. I was mostly wanting this for the zh-TW Chinese locale. I don't expect to you to add that just for one user, but if that's a possibility that would be cool. Otherwise, I'll have to see what I can do given my limited hardware.

### Current locales
[nix-shell:/nix/store]# `du -Lsh /nix/store/q5wrcaw5dmfdp9mvpxkj2wpjd58g2g9k-libreoffice-24.2.5.2-wrapped/`
**416M**	/nix/store/q5wrcaw5dmfdp9mvpxkj2wpjd58g2g9k-libreoffice-24.2.5.2-wrapped/

[nix-shell:/nix/store]# `du -Lsh hzb0iyzwcmvz1yfzy3jk2gq39dqzqam7-libreoffice-24.2.5.2/`
**1.3G**	hzb0iyzwcmvz1yfzy3jk2gq39dqzqam7-libreoffice-24.2.5.2/

### All locales
[nix-shell:/nix/store]# `du -Lsh /nix/store/m9mq3dgj94a0y1z8paxnabgw95d4xhi5-libreoffice-24.2.5.2-wrapped`
**592M**	/nix/store/m9mq3dgj94a0y1z8paxnabgw95d4xhi5-libreoffice-24.2.5.2-wrapped

[nix-shell:/nix/store]# `du -Lsh 6z0ifiyjdrw6kmds0sww9f1cind25pna-libreoffice-24.2.5.2/`
**2.9G**	6z0ifiyjdrw6kmds0sww9f1cind25pna-libreoffice-24.2.5.2/
