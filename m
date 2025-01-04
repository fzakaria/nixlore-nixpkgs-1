From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nchat: WhatsApp functionality is being disabled in the build
Date: Sat, 04 Jan 2025 17:58:34 +0000
Message-ID: <345884.c2571369158@nixpkgs.nixlore.dev>
In-Reply-To: <345884@nixpkgs.nixlore.dev>
References: <345884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345884#issuecomment-2571369158
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change looks really good! Nice work!

The only 2 minor things that I would change is the comment which I think it's not really needed and the '-DHAS_WHATSAPP=ON' line which is the default anyway so I don't think it's needed.

Nonetheless, can you create a PR for this and we'll discuss there?
