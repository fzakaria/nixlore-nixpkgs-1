From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpdocumentor: switch to buildComposerProject2
Date: Thu, 26 Dec 2024 16:30:23 +0000
Message-ID: <368328.c2562933790@nixpkgs.nixlore.dev>
In-Reply-To: <368328@nixpkgs.nixlore.dev>
References: <368328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368328#issuecomment-2562933790
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the worst news for the PHP builder, we need to find out what's wrong here. Going to check a bit now.

edit: Relatively good news, the issue is in Composer, I proposed a new patch at https://github.com/composer/composer/pull/12090
