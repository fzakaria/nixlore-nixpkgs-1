From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Fri, 29 Mar 2024 16:04:05 +0000
Message-ID: <296718.c2027425299@nixpkgs.nixlore.dev>
In-Reply-To: <296718@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#issuecomment-2027425299
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have solved the predefined instances. Now there are both facebook and instagram with predefined options, and they can be enabled. It doesn't suffice to only enable them though, as permissions and homeserver info have to be set. I think it will be better to force the user to configure these than to rely on the defaults.
