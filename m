From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldwarden: init at 0.2.7
Date: Sun, 07 Jan 2024 12:00:12 +0000
Message-ID: <278362.c1880038273@nixpkgs.nixlore.dev>
In-Reply-To: <278362@nixpkgs.nixlore.dev>
References: <278362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278362#issuecomment-1880038273
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the other packaging formats I have the upstream issue [quexten/goldwarden#12](https://github.com/quexten/goldwarden/issues/12), which I have not been able to deal with just yet. For now, the service file is a hard-coded string https://github.com/quexten/goldwarden/blob/e15cee5aa92749b395960498dd069b8794025e68/cmd/setup_linux.go#L69-L77, but if it helps you, I can make this a dedicated file upstream that you can just use. This is installed as a user-service.

This would be awesome! Thanks!
