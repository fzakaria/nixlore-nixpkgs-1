From: "MatthiasvB" <MatthiasvB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paperless thinks that consumption dir doesn't exist
Date: Tue, 31 Dec 2024 15:43:32 +0000
Message-ID: <369663.c2566546348@nixpkgs.nixlore.dev>
In-Reply-To: <369663@nixpkgs.nixlore.dev>
References: <369663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369663#issuecomment-2566546348
X-GitHub-Login: MatthiasvB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah that helped me fix it `chmod o+x /mnt/data/share`. So it's just a misleading error. I'd have expected "permission denied". I don't suppose this is something under nixpkgs control, is it?!
