From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: add postExtract option
Date: Mon, 16 Oct 2023 15:56:38 +0000
Message-ID: <261190.c1764794560@nixpkgs.nixlore.dev>
In-Reply-To: <261190@nixpkgs.nixlore.dev>
References: <261190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261190#issuecomment-1764794560
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right. This change will not require staging, so LGTM.

Note to future self: do something about [this](https://github.com/NixOS/nixpkgs/blob/fd81f77f84b3fa89995fc987999216b6f7627309/pkgs/stdenv/generic/setup.sh#L1547-L1554)
