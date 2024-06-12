From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] open-webui: 0.3.2 -> 0.3.3
Date: Wed, 12 Jun 2024 14:46:03 +0000
Message-ID: <319304.c2163221810@nixpkgs.nixlore.dev>
In-Reply-To: <319304@nixpkgs.nixlore.dev>
References: <319304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319304#issuecomment-2163221810
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you remove `litellm`

Oh nice catch, thanks! I just fixed it by removing it.

> from dependencies and add `extract_msg` and `pydub` explicitly?

They are already there actually.
