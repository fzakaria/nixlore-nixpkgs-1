From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password-gui: 1Password changed the distribution URL and deleted old versions
Date: Wed, 30 Apr 2025 16:05:29 +0000
Message-ID: <402919.c2842495632@nixpkgs.nixlore.dev>
In-Reply-To: <402919@nixpkgs.nixlore.dev>
References: <402919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402919#issuecomment-2842495632
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1Password support replied, claiming they made no changes to cause this. The URLs mentioned in this issue is working for them. I should try again.

> The development team haven't made any recent changes that would affect the tar ball URLs for 1Password for Linux to become versionless. It also looks like the versioned URL linked in your GitHub issue is working again to download the app.

...The expected URLs are back to working for sure. They weren't when I filed the issue and wrote to support@. To verify just in case this wasn't a CloudFront issue, I got results from 3 different network vantage points. A residential connection in SF Bay Area, CA; a server in Reston, VA; a network observatory node in Tokyo, JP. They all were receiving 404s for the URLs with versions in the filename.

For us, this seems solved. So I sent #403083.
