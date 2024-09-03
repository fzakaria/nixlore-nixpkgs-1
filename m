From: "ardijanr" <ardijanr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify failed to start
Date: Tue, 03 Sep 2024 19:19:45 +0000
Message-ID: <316216.c2327251192@nixpkgs.nixlore.dev>
In-Reply-To: <316216@nixpkgs.nixlore.dev>
References: <316216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316216#issuecomment-2327251192
X-GitHub-Login: ardijanr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally fixed it, seems like my issue was due to me configuring static IP and at the same time having nmcli enabled. Somehow this bugged spotify out. Everything else worked well.
