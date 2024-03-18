From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fs-uae is not reproducible
Date: Mon, 18 Mar 2024 18:16:27 +0000
Message-ID: <296946.c2004622056@nixpkgs.nixlore.dev>
In-Reply-To: <296946@nixpkgs.nixlore.dev>
References: <296946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296946#issuecomment-2004622056
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently, I learned, that there's a tool called `strip-nondeterminism`, which can help get rid of timestamps in archives. I'll try to come up with a fix using that.
