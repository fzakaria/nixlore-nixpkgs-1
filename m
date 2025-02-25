From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pretix: 2025.1.0 -> 2025.2.0
Date: Tue, 25 Feb 2025 23:19:59 +0000
Message-ID: <385104.c2683509933@nixpkgs.nixlore.dev>
In-Reply-To: <385104@nixpkgs.nixlore.dev>
References: <385104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385104#issuecomment-2683509933
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the reportlab bump which caused a pillow rebuild. And now I forgot to run nixpkgs-review. Will follow up in a few minutes. 

For the record: geoip2 causes a full django rebuild.
