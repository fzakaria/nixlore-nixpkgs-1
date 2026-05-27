From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: services.netbox.plugins
Date: Wed, 27 May 2026 17:16:02 +0000
Message-ID: <261522.c4556857862@nixpkgs.nixlore.dev>
In-Reply-To: <261522@nixpkgs.nixlore.dev>
References: <261522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261522#issuecomment-4556857862
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right, interoperability between different plugins isn't being tested in the NetBox community. Assertions seam to be too strict for this. Could we develop an integration test to validate plugin compatibility? Most fatal errors happen during database migration, so checking these should catch the majority of issues.
