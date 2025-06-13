From: "jech" <jech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Galene: pleae don't require a cert
Date: Fri, 13 Jun 2025 13:28:32 +0000
Message-ID: <356170.c2970398724@nixpkgs.nixlore.dev>
In-Reply-To: <356170@nixpkgs.nixlore.dev>
References: <356170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356170#issuecomment-2970398724
X-GitHub-Login: jech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You cannot usefully run Galene over HTTP, since WebRTC is not supported in insecure contexts.  Hence Galene's ability to run over HTTPS even when no certificate was provided.
