From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vencord: 1.9.5 -> 1.10.1
Date: Tue, 03 Sep 2024 20:28:48 +0000
Message-ID: <332423.c2327378940@nixpkgs.nixlore.dev>
In-Reply-To: <332423@nixpkgs.nixlore.dev>
References: <332423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332423#issuecomment-2327378940
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have compromised on setting a hardcoded `VENCORD_HASH` that shouldn't be relevant for anything besides the updated (that is disabled in our build).
