From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capslock: init at 0.1.1
Date: Mon, 18 Mar 2024 08:37:36 +0000
Message-ID: <278968.c2003202495@nixpkgs.nixlore.dev>
In-Reply-To: <278968@nixpkgs.nixlore.dev>
References: <278968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278968#issuecomment-2003202495
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, using the local Go was my intention. Thinking about it again, I'm not sure if it's the right thing to do. Maybe a wrapper makes more sense, people can still override with the toolchain they'd like to use. I also think that this is really inconsistent through nixpkgs (wrapping vs. requiring local runtime deps).

since we don't have a policy (as far as I'm ware), I think how it currently is is fine.
