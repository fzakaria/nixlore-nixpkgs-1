From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gg-jj: init at 0.23.0
Date: Mon, 02 Dec 2024 03:06:45 +0000
Message-ID: <360354.c2510469506@nixpkgs.nixlore.dev>
In-Reply-To: <360354@nixpkgs.nixlore.dev>
References: <360354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360354#issuecomment-2510469506
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version check fails on darwin (because it generates darwin bundle?) Please add `optionals`
