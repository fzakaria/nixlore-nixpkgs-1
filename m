From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs should do something to stop line endings being converted to CRLF
Date: Wed, 09 Jul 2025 14:25:10 +0000
Message-ID: <423762.c3052876450@nixpkgs.nixlore.dev>
In-Reply-To: <423762@nixpkgs.nixlore.dev>
References: <423762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423762#issuecomment-3052876450
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO: slowing down eval to check for this would be bad. Surely there's a way to enforce crlf behavior in git?
