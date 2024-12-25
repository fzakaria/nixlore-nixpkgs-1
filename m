From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] netbox: 4.1.3 -> 4.1.10
Date: Wed, 25 Dec 2024 00:54:04 +0000
Message-ID: <368036.c2561516059@nixpkgs.nixlore.dev>
In-Reply-To: <368036@nixpkgs.nixlore.dev>
References: <368036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368036#issuecomment-2561516059
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On an unrelated note, I noticed that `django-rich` was introduced as a dependency in netbox 4 but isn't packaged in nixpkgs nor contained in the dependencies for the netbox derivation. It obviously works without it, but why was it skipped?
