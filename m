From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: FontAsset.cs and Liberation Sans Do Not Exist
Date: Sun, 01 Jun 2025 04:59:31 +0000
Message-ID: <412803.c2926514200@nixpkgs.nixlore.dev>
In-Reply-To: <412803@nixpkgs.nixlore.dev>
References: <412803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412803#issuecomment-2926514200
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if this is because the current Unity Editor UI font is Inter, which seems to be what the editor is bundled with right now; maybe at some point in the past it was Liberation Sans and that was hard-coded into these tools? I wonder if this is reproducible on other Linux systems or on Windows.
