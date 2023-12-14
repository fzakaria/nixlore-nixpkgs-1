From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud28: init at 28.0.0, nextcloud27: 27.1.4 -> 27.1.5, nextcloud26: 26.0.9 -> 26.0.10
Date: Thu, 14 Dec 2023 19:03:23 +0000
Message-ID: <273858.r1782520803@nixpkgs.nixlore.dev>
In-Reply-To: <273858@nixpkgs.nixlore.dev>
References: <273858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273858#pullrequestreview-1782520803
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested the new NC28 on a small-size production deployment (100G of data) on stable NixOS 23.11:

- Onlyoffice.
- Adding the classical missing indexes.
- The new Vue.js Files application.

Everything works, good to go for me.

Reviewed-by: RaitoBezarius <RaitoBezarius@users.noreply.github.com>
