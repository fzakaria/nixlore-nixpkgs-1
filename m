From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incorrect license: xz
Date: Mon, 13 Jan 2025 01:13:36 +0000
Message-ID: <373326.c2586016234@nixpkgs.nixlore.dev>
In-Reply-To: <373326@nixpkgs.nixlore.dev>
References: <373326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373326#issuecomment-2586016234
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the .dev output likely should not have the same .meta.license field as .out

I'm pretty sure per-output licensing isn't a thing, unfortunately.

The best we can do is add all three licenses in the `meta.license` list and include comments explaining which license applies at any given time.
