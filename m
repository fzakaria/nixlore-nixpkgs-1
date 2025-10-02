From: "amano-takahisa" <amano-takahisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to add / run packages with pixi
Date: Thu, 02 Oct 2025 12:24:40 +0000
Message-ID: <316443.c3360965320@nixpkgs.nixlore.dev>
In-Reply-To: <316443@nixpkgs.nixlore.dev>
References: <316443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316443#issuecomment-3360965320
X-GitHub-Login: amano-takahisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'buildFHSUserEnv' has been renamed to 'buildFHSEnv' and was removed in 25.11.
Just replace it from @jennydaman 's code and worked.
