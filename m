From: "c31io" <c31io@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatbox: fix updateScript
Date: Tue, 08 Apr 2025 08:48:33 +0000
Message-ID: <397039.c2785703410@nixpkgs.nixlore.dev>
In-Reply-To: <397039@nixpkgs.nixlore.dev>
References: <397039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397039#issuecomment-2785703410
X-GitHub-Login: c31io
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`r-ryantm` fail silently with a wrong package name in `#!-interpreter`

[r-ryantm log](https://r.ryantm.com/log/chatbox/2025-04-08.log)

On my machine, it falls back to a shell with required packages and successfully updates to 1.11.8
