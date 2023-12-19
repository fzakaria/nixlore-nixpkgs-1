From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oterm: init at 0.1.17
Date: Tue, 19 Dec 2023 15:19:37 +0000
Message-ID: <274759.c1862967970@nixpkgs.nixlore.dev>
In-Reply-To: <274759@nixpkgs.nixlore.dev>
References: <274759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274759#issuecomment-1862967970
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests depend on http connection and thus are not applicable.

Then, could you please add `doCheck = false` with such a comment?
Besides this, LGTM.
