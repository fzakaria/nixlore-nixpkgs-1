From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: package und use upstream systemd unit
Date: Fri, 02 Aug 2024 16:31:41 +0000
Message-ID: <313634.c2265755860@nixpkgs.nixlore.dev>
In-Reply-To: <313634@nixpkgs.nixlore.dev>
References: <313634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313634#issuecomment-2265755860
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Evgeny Kurnevsky (2024-08-02 18:25:33)
> Was it intentional that the group/user in systemd are removed?
> Here it was added https://github.com/NixOS/nixpkgs/pull/315697 .
> Right now linux user is created but not used which seems wrong.

It's still used; It's set in upstream's systemd service file:
https://github.com/stalwartlabs/mail-server/blob/v0.8.5/resources/systemd/stalwart-mail.service#L17-L18
