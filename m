From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor; suwayomi-webui: init at 20251230.01
Date: Wed, 05 Nov 2025 19:07:42 +0000
Message-ID: <404187.c3492885021@nixpkgs.nixlore.dev>
In-Reply-To: <404187@nixpkgs.nixlore.dev>
References: <404187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404187#issuecomment-3492885021
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed I forgot this. I'm trying to patch the module so that it can be update in this PR as well: there is an issue with the the built version of suwayomi, a lot of config options must be set at launch time. I'll send you a patch as soon as possible that you will be able to apply (and review of course if you want to) to fix the issues created by those changes
