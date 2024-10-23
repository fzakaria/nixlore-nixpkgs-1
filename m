From: "aymanbagabas" <aymanbagabas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr: add user, group, and dataDir options
Date: Wed, 23 Oct 2024 14:04:09 +0000
Message-ID: <350715.c2432318993@nixpkgs.nixlore.dev>
In-Reply-To: <350715@nixpkgs.nixlore.dev>
References: <350715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350715#issuecomment-2432318993
X-GitHub-Login: aymanbagabas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any use cases where dynamic user doesn't allow?

Yes, I would like to keep Prowlarr's data under my user/group permissions, and as far as I understand, using a dynamic user will store the data in a tmp directory rather than unser `/var/lib`
