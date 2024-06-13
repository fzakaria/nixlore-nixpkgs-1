From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.netbox-documents: init at 0.7.0; python311Packages.drf-extra-fields: init at 3.7.0
Date: Thu, 13 Jun 2024 11:05:12 +0000
Message-ID: <312866.c2165332384@nixpkgs.nixlore.dev>
In-Reply-To: <312866@nixpkgs.nixlore.dev>
References: <312866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312866#issuecomment-2165332384
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felbinger yes, right now we run migrations and related only when upgrading NetBox, as these operations can take quite a bit of time (even if they end up not doing anything). We should modify that behavior so that this gets run on plugin installation / removal too. Not exactly sure how to do that yet.
