From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: 0-unstable-2024-02-01 -> unstable-2024-02-05
Date: Fri, 09 Feb 2024 12:43:24 +0000
Message-ID: <286660.c1935864516@nixpkgs.nixlore.dev>
In-Reply-To: <286660@nixpkgs.nixlore.dev>
References: <286660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286660#issuecomment-1935864516
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @onemoresuza don't worry about version not having 0- there is work being done on updater to fix it in #280501

Thanks for the heads up, @kirillrdy. 

Could you also merge #286639 (harec update)? It and hare were always updated in the same PR before I've added the `updateScript` for them. Now I've realized that, until hare bundles harec into its repo --- which is bound to happen soon ---, r-ryantm updates workflow does not work for them since it may update one without updating the other, or they me updated not simultaneously --- as is the case now.
