From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox_4_2: 4.2.3 -> 4.2.5
Date: Tue, 11 Mar 2025 18:17:48 +0000
Message-ID: <388515.c2715299347@nixpkgs.nixlore.dev>
In-Reply-To: <388515@nixpkgs.nixlore.dev>
References: <388515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388515#issuecomment-2715299347
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in #376100, it seems the GraphQL API part of the `netbox_4_2` test don't pass due to the change in the `prefix` model:

https://logs.ofborg.org/?key=nixos/nixpkgs.388515&attempt_id=40888621-6a41-4669-8687-3db3f6fb3fd7
