From: "aikooo7" <aikooo7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Fri, 05 Apr 2024 23:23:56 +0000
Message-ID: <287908.c2040759120@nixpkgs.nixlore.dev>
In-Reply-To: <287908@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#issuecomment-2040759120
X-GitHub-Login: aikooo7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The overlay stuff doesn't seem to work properly to allow writes to config files and such; it looks like the /nix/store stuff is placed _above_ the writable user directory, so it overshadows everything. Reversing this order uncovers another problem — the blind copying of the `public` folder erases `public/settings.json`, which is needed to retain critical settings. I am unsure how to prevent this from happening, other than to separate the `settings.json` and only copy it if it does not exist yet. (Though I'm sure SillyTavern could create it by itself.)

So that means I shouldn't be copying the public/settings.json? Sorry if I am misunderstanding it.
