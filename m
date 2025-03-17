From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legcord: add `autoPatchElfHook` for venmic module
Date: Mon, 17 Mar 2025 16:50:44 +0000
Message-ID: <388827.c2730219243@nixpkgs.nixlore.dev>
In-Reply-To: <388827@nixpkgs.nixlore.dev>
References: <388827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388827#issuecomment-2730219243
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean `autoPatchelfHook` is not preferable, what about creating a separate drv for venmic then copying it to there, it would remove the need for `autoPatchelfHook` right?
