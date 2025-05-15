From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] update-source-version: escape ampersand in new url
Date: Thu, 15 May 2025 09:36:21 +0000
Message-ID: <407260.r2842985107@nixpkgs.nixlore.dev>
In-Reply-To: <407260@nixpkgs.nixlore.dev>
References: <407260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407260#pullrequestreview-2842985107
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks.

`[` and `]` are also somewhat common in URLs so the switch to BRE for `oldUrlEscaped` as suggested in https://github.com/NixOS/nixpkgs/pull/407147#pullrequestreview-2841493917 might be even better, but this is already an improvement.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
