From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.akonadi: restore sqlite default
Date: Fri, 01 Mar 2024 08:25:08 +0000
Message-ID: <292495.c1972732030@nixpkgs.nixlore.dev>
In-Reply-To: <292495@nixpkgs.nixlore.dev>
References: <292495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292495#issuecomment-1972732030
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it doesn't want to work with sqlite now either, see #292450. We might have to go back to mysql, at least for now...
