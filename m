From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.keycloak: 4.4.0 -> 5.0.0
Date: Mon, 17 Mar 2025 11:40:42 +0000
Message-ID: <373874.c2729172222@nixpkgs.nixlore.dev>
In-Reply-To: <373874@nixpkgs.nixlore.dev>
References: <373874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373874#issuecomment-2729172222
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone coming on this PR, this broke migration from mrparkers/keycloak to keycloak/keycloak. For the fix: you need to migrate your state manually by replacing the references to the old provider.
