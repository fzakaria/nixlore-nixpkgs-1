From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capslock: init at 0.1.1
Date: Mon, 18 Mar 2024 06:25:50 +0000
Message-ID: <278968.c2003017115@nixpkgs.nixlore.dev>
In-Reply-To: <278968@nixpkgs.nixlore.dev>
References: <278968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278968#issuecomment-2003017115
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The program doesn't work if their is no go binary in your path, I guess this is fine in this case because you want capslock to use the same go version you have locally and not some go version from nixpkgs, if so would you mind adding a comment in the package so it's clear to other people?

Yes, using the local Go was my intention. Thinking about it again, I'm not sure if it's the right thing to do. Maybe a wrapper makes more sense, people can still override with the toolchain they'd like to use. I also think that this is really inconsistent through nixpkgs (wrapping vs. requiring local runtime deps).
