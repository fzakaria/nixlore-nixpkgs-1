From: "ttrei" <ttrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Mon, 09 Sep 2024 19:53:58 +0000
Message-ID: <339921.c2338959104@nixpkgs.nixlore.dev>
In-Reply-To: <339921@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#issuecomment-2338959104
X-GitHub-Login: ttrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PS: I think img-clip can be removed... avante only complains about it not being there once and then just work normally

yeah, i was wrong, it really is optional. i just had `require('img-clip').setup ({})` in my config :roll_eyes:
