From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Sat, 13 Apr 2024 11:09:08 +0000
Message-ID: <302136.c2053615163@nixpkgs.nixlore.dev>
In-Reply-To: <302136@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#issuecomment-2053615163
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well. Funny coincidence, I was also just trying to get a build from source to work: [This](https://git.lel.lol/patrick/nix-config/src/commit/bfc7edcdde260cebb0f9dbccfa88d31863da46bd/pkgs/firefly-iii.nix) seems to work but as you said I think some translations are missing as well as some javascript 
```
Only in result_old/public/v1/js: app.js
Only in result_old/public/v1/js: app.js.LICENSE.txt
Only in result_old/public/v1/js: app_vue.js
Only in result_old/public/v1/js: app_vue.js.LICENSE.txt
Only in result_old/public/v1/js: create_transaction.js
Only in result_old/public/v1/js: create_transaction.js.LICENSE.txt
Only in result_old/public/v1/js: edit_transaction.js
Only in result_old/public/v1/js: edit_transaction.js.LICENSE.txt
Only in result_old/public/v1/js: profile.js
Only in result_old/public/v1/js: profile.js.LICENSE.txt
Only in result_old/public/v1/js/webhooks: create.js
Only in result_old/public/v1/js/webhooks: create.js.LICENSE.txt
Only in result_old/public/v1/js/webhooks: edit.js
Only in result_old/public/v1/js/webhooks: edit.js.LICENSE.txt
Only in result_old/public/v1/js/webhooks: index.js
Only in result_old/public/v1/js/webhooks: index.js.LICENSE.txt
Only in result_old/public/v1/js/webhooks: show.js
Only in result_old/public/v1/js/webhooks: show.js.LICENSE.txt
```

So far with my short tests it seems to work, but I'm not fully confident.
