From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lug-helper: init at 2.18
Date: Sun, 18 Aug 2024 16:18:17 +0000
Message-ID: <331526.c2295315483@nixpkgs.nixlore.dev>
In-Reply-To: <331526@nixpkgs.nixlore.dev>
References: <331526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331526#issuecomment-2295315483
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I haven't tested this but looks like [`helper_dir`](https://github.com/starcitizen-lug/lug-helper/blob/a27a90dea554427b2e5d551f27341ccdf1c6372b/lug-helper.sh#L122) will have to be patched in order for the [bundled files](https://github.com/starcitizen-lug/lug-helper/blob/a27a90dea554427b2e5d551f27341ccdf1c6372b/lug-helper.sh#L155-L173) to work.~~

Edit: Not necessary since the script uses `dirname`
