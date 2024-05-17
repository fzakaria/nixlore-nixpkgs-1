From: "ASHGOLDOFFICIAL" <ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wildcard: init at 0.3.3
Date: Fri, 17 May 2024 08:09:04 +0000
Message-ID: <312389.c2116988290@nixpkgs.nixlore.dev>
In-Reply-To: <312389@nixpkgs.nixlore.dev>
References: <312389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312389#issuecomment-2116988290
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first attemp to package something. So I would like to hear some advices and best practices. I also have a question: I looked at other GNOME Rust/meson apps, and I've seen that many add `libadwaita` to `buildInputs`. If I understand correctly, it means that `libadwaita` is used during runtime. Is it so? Because I've managed to open package without it but I suppose `libadwaita` was already installed with some other application (I don't know, need help).

And if anybody wants to be a maintainer, tell me. I'm not sure I'm capable of being one at this point.
