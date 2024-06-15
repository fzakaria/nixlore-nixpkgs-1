From: "wizardlink" <wizardlink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.3
Date: Sat, 15 Jun 2024 07:17:20 +0000
Message-ID: <319501.c2169174681@nixpkgs.nixlore.dev>
In-Reply-To: <319501@nixpkgs.nixlore.dev>
References: <319501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319501#issuecomment-2169174681
X-GitHub-Login: wizardlink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per #290715, `pnpm.fetchDeps` does not works in monorepos, which is the case of `vtsls` so the alternatives would be to just fetch it pre-compiled from the npm registry or maintain a fork of it without `pnpm` which I don't know if I'd have the time for.

What are your thoughts @SuperSandro2000?
