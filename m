From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 6.3.1.5673 -> 6.2.11.5069 (x86_64-linux only)
Date: Tue, 14 Jan 2025 14:19:35 +0000
Message-ID: <372511.c2590045807@nixpkgs.nixlore.dev>
In-Reply-To: <372511@nixpkgs.nixlore.dev>
References: <372511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372511#issuecomment-2590045807
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ecotechie  This downgrade prevents SSO login (see picture)
> 
> ![image](https://github.com/user-attachments/assets/fd38c754-430b-402b-abd3-7cfaac1d0e30)

The "upgrade" prevents running at all. See the defect that this closed. It must be fixed before we can upgrade. 

FWIW I use SSO and can sign on with this version: the SSO/version requirement is coming from your specific enterprise.
