From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: package und use upstream systemd unit
Date: Fri, 02 Aug 2024 16:25:11 +0000
Message-ID: <313634.c2265746059@nixpkgs.nixlore.dev>
In-Reply-To: <313634@nixpkgs.nixlore.dev>
References: <313634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313634#issuecomment-2265746059
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was it intentional that the group/user in systemd are removed? Here it was added https://github.com/NixOS/nixpkgs/pull/315697 . Right now linux user is created but not used which seems wrong.
